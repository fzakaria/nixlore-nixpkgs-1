From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: install the default limits config, make group always exist
Date: Fri, 16 Aug 2024 10:34:37 +0000
Message-ID: <335066.c2293263777@nixpkgs.nixlore.dev>
In-Reply-To: <335066@nixpkgs.nixlore.dev>
References: <335066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335066#issuecomment-2293263777
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This allows people to just add themselves to the pipewire group and get the right RT limits.

Is there a particulate reason to choose the pipewire group over the audio group, just curious, I see why both choices make sense.
