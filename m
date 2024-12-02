From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 not starting after upgrade to 24.11
Date: Mon, 02 Dec 2024 15:13:28 +0000
Message-ID: <361095.c2511806817@nixpkgs.nixlore.dev>
In-Reply-To: <361095@nixpkgs.nixlore.dev>
References: <361095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361095#issuecomment-2511806817
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are using nerdfonts, remember to run `fc-cache -r`, which (partially) solved my problem.
