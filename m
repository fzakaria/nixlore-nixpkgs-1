From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocprofiler: Default rocprofiler always fails; hsa-amd-aqlprofile-bin should be incorporated
Date: Sat, 09 Aug 2025 01:24:22 +0000
Message-ID: <418825.c3169616158@nixpkgs.nixlore.dev>
In-Reply-To: <418825@nixpkgs.nixlore.dev>
References: <418825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418825#issuecomment-3169616158
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confusingly, aqlprofile has the same loading code and when it fails after successfully loading the aqlprofile.so it's the one in it that's erroring.

https://github.com/ROCm/aqlprofile/blob/8f7db79a2c719f234fe84b1bf5c5e546ba8bdb13/src/util/hsa_rsrc_factory.cpp#L135
