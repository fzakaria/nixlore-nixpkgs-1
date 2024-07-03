From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `thinkfan` fails to run
Date: Wed, 03 Jul 2024 09:05:33 +0000
Message-ID: <324253.c2205483780@nixpkgs.nixlore.dev>
In-Reply-To: <324253@nixpkgs.nixlore.dev>
References: <324253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324253#issuecomment-2205483780
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration looks ok, but you may have to specify the sensor. Please, post the output of `journalctl -u thinkfan`.
