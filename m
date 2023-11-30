From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.3 -> 3.8.1
Date: Thu, 30 Nov 2023 20:21:22 +0000
Message-ID: <271240.c1834491540@nixpkgs.nixlore.dev>
In-Reply-To: <271240@nixpkgs.nixlore.dev>
References: <271240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271240#issuecomment-1834491540
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `--print-result` did not print a result. There were a handful of Python packages that failed to build. Regressions in leaf packages is not a problem with a change like this.
