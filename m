From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: remove duplicate, broken d-bus service
Date: Mon, 13 Jan 2025 02:10:50 +0000
Message-ID: <373282.c2586053920@nixpkgs.nixlore.dev>
In-Reply-To: <373282@nixpkgs.nixlore.dev>
References: <373282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373282#issuecomment-2586053920
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd has some funny merging behaviour when it comes to dropin services, so we would likely have to look at upstream in either case. Historically the [upstream service](https://github.com/waydroid/waydroid/blob/main/systemd/waydroid-container.service) has changed about once a year.
