From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasmashell needs long to start (Plasma6)
Date: Sat, 09 Mar 2024 23:56:37 +0000
Message-ID: <294595.c1987015249@nixpkgs.nixlore.dev>
In-Reply-To: <294595@nixpkgs.nixlore.dev>
References: <294595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294595#issuecomment-1987015249
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long start may be due to configs remaining from Plasma 5. They can refer no longer existing applets and etc slowing down the start.
