From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-13
Date: Sat, 16 Mar 2024 12:39:01 +0000
Message-ID: <295458.c2001975040@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458#issuecomment-2001975040
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debugpy tests are a mess. They don't fail on linux right now because you disabled them in the last staging cycle. Kira does not seem to have time to look into them right now, so we should disable them altogether for now.
