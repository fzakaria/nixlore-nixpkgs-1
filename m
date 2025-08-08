From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocprofiler: Default rocprofiler always fails; hsa-amd-aqlprofile-bin should be incorporated
Date: Fri, 08 Aug 2025 14:53:10 +0000
Message-ID: <418825.c3168211114@nixpkgs.nixlore.dev>
In-Reply-To: <418825@nixpkgs.nixlore.dev>
References: <418825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418825#issuecomment-3168211114
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some progress on this in #427944, we have a new failure!

`aqlprofile API table load failed: HSA_STATUS_ERROR: A generic error has occurred.`
