From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 21:42:26 +0000
Message-ID: <385636.r2652826690@nixpkgs.nixlore.dev>
In-Reply-To: <385636@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#pullrequestreview-2652826690
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, diff LGTM! Only one thing left: due to https://github.com/k4yt3x/video2x/blob/66778b7febdb76026147f79ce32b7c740002f424/src/conversions.cpp#L14, it only builds on x86_64, so `platforms = [ "x86_64-linux" ];`
