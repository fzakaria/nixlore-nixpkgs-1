From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.apache-beam: 2.50.0 -> 2.54.0
Date: Wed, 14 Feb 2024 20:51:28 +0000
Message-ID: <278877.c1944571168@nixpkgs.nixlore.dev>
In-Reply-To: <278877@nixpkgs.nixlore.dev>
References: <278877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278877#issuecomment-1944571168
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requirements are so strict... we will never get this thing to build :/
```
Checking runtime dependencies for apache_beam-2.54.0-cp311-cp311-linux_x86_64.whl
  - dill<0.3.2,>=0.3.1.1 not satisfied by version 0.3.7
  - cloudpickle~=2.2.1 not satisfied by version 3.0.0
  - js2py not installed
  - jsonschema not installed
  - jsonpickle not installed
  - numpy<1.25.0,>=1.14.3 not satisfied by version 1.26.2
  - protobuf!=4.0.*,!=4.21.*,!=4.22.0,!=4.23.*,!=4.24.*,<4.26.0,>=3.20.3 not satisfied by version 4.24.4
  - pyarrow<15.0.0,>=3.0.0 not satisfied by version 15.0.0
  - pyarrow-hotfix not installed
```
