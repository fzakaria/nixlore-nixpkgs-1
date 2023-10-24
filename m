From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove managementFrameProtection in favour of clearer default
Date: Tue, 24 Oct 2023 13:53:07 +0000
Message-ID: <263138.r1694926643@nixpkgs.nixlore.dev>
In-Reply-To: <263138@nixpkgs.nixlore.dev>
References: <263138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263138#pullrequestreview-1694926643
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree that this is probably a good change, I can't see any downsides doing it that way right now. Although this should definitely get a `mkRemovedOptionModule` to not break existing configs.
