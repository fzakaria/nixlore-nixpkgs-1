From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwalkingpad: init at 0.1-git.556bca7
Date: Thu, 15 Feb 2024 12:10:18 +0000
Message-ID: <289023.c1945973282@nixpkgs.nixlore.dev>
In-Reply-To: <289023@nixpkgs.nixlore.dev>
References: <289023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289023#issuecomment-1945973282
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Also note that I didn't include a custom `buildStep`, as the default one builds the app just fine. However, in [the build instructions in the app's README](https://github.com/DorianRudolph/QWalkingPad?tab=readme-ov-file#linux), a custom flag is passed to `cmake`: `-DCMAKE_BUILD_TYPE=RELEASE`. I'm not sure if this flag is included by default, or whether I should do anything to include it.
