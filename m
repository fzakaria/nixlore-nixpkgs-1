From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdr-j-fm: init at 3.16-unstable-2023-12-07
Date: Mon, 03 Jun 2024 20:40:58 +0000
Message-ID: <316852.c2146084031@nixpkgs.nixlore.dev>
In-Reply-To: <316852@nixpkgs.nixlore.dev>
References: <316852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316852#issuecomment-2146084031
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK Apparently I misunderstood completely the `cmakeFlags` that upstream supports and how are they related to the devices' buildInputs I added initially. Now I read upstream's cmake files and it should be good.
