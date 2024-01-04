From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: fix darwin build & add file for metal
Date: Thu, 04 Jan 2024 15:46:55 +0000
Message-ID: <278694.c1877320524@nixpkgs.nixlore.dev>
In-Reply-To: <278694@nixpkgs.nixlore.dev>
References: <278694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278694#issuecomment-1877320524
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is /bin/ the necessary place for that file? We should avoid 'polluting' the PATH if not.
