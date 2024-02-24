From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rPackages.hdf5r: fix compile error
Date: Sat, 24 Feb 2024 09:25:46 +0000
Message-ID: <291004.c1962309351@nixpkgs.nixlore.dev>
In-Reply-To: <291004@nixpkgs.nixlore.dev>
References: <291004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291004#issuecomment-1962309351
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested successfully on linux-aarch64 (rpi5):

```
> hdf5r::h5version()
hdf5r version 1.3.8 with C-library HDF5 Version  1.10.11 
[1] "1.10.11"
```
