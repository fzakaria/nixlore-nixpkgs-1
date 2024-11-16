From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-blackbox-explorer: init at 7.0.1
Date: Sat, 16 Nov 2024 10:36:31 +0000
Message-ID: <310813.c2480515729@nixpkgs.nixlore.dev>
In-Reply-To: <310813@nixpkgs.nixlore.dev>
References: <310813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310813#issuecomment-2480515729
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we have to do something with https://github.com/NixOS/nixpkgs/pull/310809. Neither inav-blackbox-explorer, inav-configurator nor betaflight-configurator work with the current nwjs. The app starts and shows the first screen almost correctly but the UI doesn't initialize properly and no control elements actually work.
