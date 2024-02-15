From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire: is ffmpeg support necessary/useful?
Date: Thu, 15 Feb 2024 01:33:02 +0000
Message-ID: <288911.c1945223956@nixpkgs.nixlore.dev>
In-Reply-To: <288911@nixpkgs.nixlore.dev>
References: <288911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288911#issuecomment-1945223956
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It basically builds a graph node that can encode/decode stuff with ffmpeg. I think it should be safe to cut, as it's a pretty obscure use case, and people that really need it can override it easily.
