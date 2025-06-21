From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocprofiler: Default rocprofiler always fails; hsa-amd-aqlprofile-bin should be incorporated
Date: Sat, 21 Jun 2025 19:59:00 +0000
Message-ID: <418825.c2993746687@nixpkgs.nixlore.dev>
In-Reply-To: <418825@nixpkgs.nixlore.dev>
References: <418825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418825#issuecomment-2993746687
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to try to fix this as part of the 6.4 bump as AMD finally made hsa-amd-aqlprofile open source, so we can depend on it by default without unfree issues.
