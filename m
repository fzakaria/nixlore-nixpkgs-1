From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Wed, 17 Apr 2024 08:33:13 +0000
Message-ID: <299589.c2060705157@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2060705157
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how ROCm works, but if we're not getting ROCm in Hydra in 24.05 then would it be possible instead to make an override to build a single target? (if that's even possible)
Could be done as a module that would have effect on everything that uses ROCm. Tried building ollama yesterday on OC'd 5600x and it was like 2-3 hours before failing :(
