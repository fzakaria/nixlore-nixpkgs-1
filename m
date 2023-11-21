From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorflow-probability: 0.21.0 -> 0.24.0
Date: Tue, 21 Nov 2023 10:10:02 +0000
Message-ID: <268911.c1820606656@nixpkgs.nixlore.dev>
In-Reply-To: <268911@nixpkgs.nixlore.dev>
References: <268911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268911#issuecomment-1820606656
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/!\ We need to wait for `tensorflow` to be updated as this version of `tensorflow-probability` is too recent for `tensorflow` 2.13.0

```
ImportError: This version of TensorFlow Probability requires TensorFlow version >= 2.15; Detected an installation of version 2.13.0. Please upgrade TensorFlow to proceed.
```
