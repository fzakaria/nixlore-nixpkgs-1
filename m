From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_7: 7.0 -> 7.0.1
Date: Thu, 06 Jun 2024 17:48:44 +0000
Message-ID: <316998.r2102734374@nixpkgs.nixlore.dev>
In-Reply-To: <316998@nixpkgs.nixlore.dev>
References: <316998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316998#pullrequestreview-2102734374
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This still breaks handbrake's ffmpeg because they use overrideAttrs to pass the version which ffmpeg does not use anymore.

I'll create a patch for that.
