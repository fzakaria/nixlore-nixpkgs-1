From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: enable additional encoders
Date: Fri, 26 Jul 2024 19:14:32 +0000
Message-ID: <330056.c2253327277@nixpkgs.nixlore.dev>
In-Reply-To: <330056@nixpkgs.nixlore.dev>
References: <330056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330056#issuecomment-2253327277
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aom is slow so the default is probably suboptimal

Keep in mind that the purpose here is singular frames where iframe quality matters most and speed is almost secondary. The performance of either encoder in motion pictures has little relevance here.
