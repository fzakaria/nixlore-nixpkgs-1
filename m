From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] materialx: 1.38.10 -> 1.39.3, openimageio_2: unpin and drop, robin-map: 1.3.0 -> 1.4.0
Date: Thu, 24 Jul 2025 15:38:35 +0000
Message-ID: <423590.c3113952546@nixpkgs.nixlore.dev>
In-Reply-To: <423590@nixpkgs.nixlore.dev>
References: <423590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423590#issuecomment-3113952546
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce the `unblob` failure and it's unlikely to be affected by a header only library bump 5 dependencies deep:
```
┃ │     │     ├─ ✔ robin-map-1.4.0 
┃ │     │  ┌─ ✔ gnustep-libobjc-2.2.1 ⏱ 3s
┃ │     ├─ ✔ gnustep-make-2.9.3 ⏱ 4s
┃ │  ┌─ ✔ gnustep-base-1.29.0 ⏱ 1m36s
┃ ├─ ✔ unar-1.10.8 ⏱ 9s
┃ ✔ unblob-25.5.26 ⏱ 1m46s
```
