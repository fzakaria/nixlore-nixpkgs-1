From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.apache-beam: 2.50.0 -> 2.54.0
Date: Tue, 23 Jan 2024 16:41:10 +0000
Message-ID: <278877.c1906474901@nixpkgs.nixlore.dev>
In-Reply-To: <278877@nixpkgs.nixlore.dev>
References: <278877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278877#issuecomment-1906474901
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Need to resolve conflicts then can approve.

I rebased on `master`.
Currently failing with:
```
Checking runtime dependencies for apache_beam-2.53.0-cp311-cp311-linux_x86_64.whl
  - dill<0.3.2,>=0.3.1.1 not satisfied by version 0.3.7
  - cloudpickle~=2.2.1 not satisfied by version 3.0.0
  - js2py not installed
  - jsonschema not installed
  - jsonpickle not installed
  - numpy<1.25.0,>=1.14.3 not satisfied by version 1.26.2
  - objsize<0.7.0,>=0.6.1 not satisfied by version 0.7.0
  - protobuf!=4.0.*,!=4.21.*,!=4.22.0,!=4.23.*,!=4.24.*,<4.26.0,>=3.20.3 not satisfied by version 4.24.4
  - pyarrow-hotfix not installed
```
