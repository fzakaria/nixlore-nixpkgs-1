From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: use mkEnableOption
Date: Sun, 22 Oct 2023 17:18:24 +0000
Message-ID: <262565.c1774149734@nixpkgs.nixlore.dev>
In-Reply-To: <262565@nixpkgs.nixlore.dev>
References: <262565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262565#issuecomment-1774149734
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't particularly like mkEnableOption, and because of that I actually made a local branch this week that introduce `mkBoolOption <default_value> <free_form_description>`. But I'm not sure it's worth it?
