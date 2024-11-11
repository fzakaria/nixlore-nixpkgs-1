From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvsp: init at 3.41.0
Date: Mon, 11 Nov 2024 16:42:43 +0000
Message-ID: <353536.c2468603992@nixpkgs.nixlore.dev>
In-Reply-To: <353536@nixpkgs.nixlore.dev>
References: <353536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353536#issuecomment-2468603992
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luzpaz for that I'd have to analyse the situation a bit more precisely. It just deviates from the standard way by a far margin, thus building it is really not as straightforward as just using automake to derive which build type it is. Just knowing it's cmake and providing flags will fail as it doesn't know that it has to build the libraries first or the openvsp build will fail. All I can say right now is that I've never seen a software ship its dependencies as zip files and then require the user to build them. Feels like a bunch of windows devs to me.
