From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: add godot_4-mono
Date: Sun, 03 Nov 2024 14:05:06 +0000
Message-ID: <353242.c2453439808@nixpkgs.nixlore.dev>
In-Reply-To: <353242@nixpkgs.nixlore.dev>
References: <353242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353242#issuecomment-2453439808
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we just default `withMono` to true on systems that have dotnet?

I'm not sure how valuable it is to maintain a non-mono package.
