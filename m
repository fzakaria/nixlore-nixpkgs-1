From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_plausible:_2.0.0_=E2=86=92_2.1.0?=
Date: Tue, 02 Jul 2024 01:23:35 +0000
Message-ID: <314768.c2201609943@nixpkgs.nixlore.dev>
In-Reply-To: <314768@nixpkgs.nixlore.dev>
References: <314768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314768#issuecomment-2201609943
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I havent looked at this in years, but the principle is similar in every lamguage.
During the python build process there is a rust build function called maturin that runs. With ruslter, its similar if i remember correctly. 
Each dependency has a build script, so its about overriding the dependencies for that particular dependency, adding what is needed to compile rust and moving the resulting object in the right place.
I know this is very vague, but its the best i have unfortunately, i am a little time constrainted at the moment.
