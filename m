From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Microphone detected but no Sound recieved
Date: Thu, 05 Sep 2024 02:35:24 +0000
Message-ID: <271847.c2330482291@nixpkgs.nixlore.dev>
In-Reply-To: <271847@nixpkgs.nixlore.dev>
References: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847#issuecomment-2330482291
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deleting `~/.local/state/wireplumber` and rebooting fixed it for me

@kquote03 Thanks, this works for me, but this state is quickly disrupted to the point where I have to delete the directory again, it seems it's not a final solution. Is there a better way to handle this?
