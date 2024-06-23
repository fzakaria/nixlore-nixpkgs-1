From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow setting a name for Azure VHD images
Date: Sun, 23 Jun 2024 13:54:46 +0000
Message-ID: <321813.r2134285432@nixpkgs.nixlore.dev>
In-Reply-To: <321813@nixpkgs.nixlore.dev>
References: <321813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321813#pullrequestreview-2134285432
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not on top of these things, I only merged one PR to this code. But from what I gather here, I'm not sure this cosmetic change is a good idea to bake into the build script, since changing a name will require a full rebuild. If this is really important - I'm not familiar with the use case here - I'd probably do it as a wrapper that merely renames the file. @Ners IIRC you recently worked on this, can you comment?
