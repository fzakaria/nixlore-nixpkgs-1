From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 124.0.6367.207 -> 125.0.6422.60
Date: Thu, 16 May 2024 00:53:47 +0000
Message-ID: <312076.c2113712275@nixpkgs.nixlore.dev>
In-Reply-To: <312076@nixpkgs.nixlore.dev>
References: <312076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312076#issuecomment-2113712275
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is green except for that ungoogled-chromium now no longer builds because I updated the widevine patch and ungoogled is not yet on 125. Do we need to keep two copies of it?
