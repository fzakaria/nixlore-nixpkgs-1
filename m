From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Tue, 18 Feb 2025 14:48:31 +0000
Message-ID: <271442.c2665934856@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2665934856
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply.

I still get the same error, even after adding the `SupplementaryGroups`.

In case it can be of any use, here is `squeezelite-pulse`'s output when I get it to list audio devices:
```
$ /nix/store/4yh6gi2zb7qb6j6h1llx1zxlzra4ncwc-squeezelite-pulse-2.0.0.1518/bin/squeezelite-pulse -l
Failed to create secure directory (/run/user/1000/pulse): Operation not permitted
Output devices:
  alsa_output.REDACTED
```
