From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove managementFrameProtection in favour of clearer default
Date: Mon, 30 Oct 2023 13:04:15 +0000
Message-ID: <263138.c1785151959@nixpkgs.nixlore.dev>
In-Reply-To: <263138@nixpkgs.nixlore.dev>
References: <263138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263138#issuecomment-1785151959
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that this is probably a good change, I can't see any downsides doing it that way right now. Although this should definitely get a mkRemovedOptionModule to not break existing configs.

@oddlama , have any examples on how to do this for options with placeholder variables in them such as `services.hostapd.radios.<name>.networks.<name>.managementFrameProtection`? I can only find examples with a fixed option.
