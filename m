From: "tukanoidd" <tukanoidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Tracy_0.11.1_=E2=86=92_0.12.1?=
Date: Mon, 16 Jun 2025 11:01:04 +0000
Message-ID: <417177.c2976104068@nixpkgs.nixlore.dev>
In-Reply-To: <417177@nixpkgs.nixlore.dev>
References: <417177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417177#issuecomment-2976104068
X-GitHub-Login: tukanoidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was looking into it and just a heads-up, seems like the newest version requires network connection to [clone dependencies at build-time](https://release-assets.githubusercontent.com/github-production-release-asset/248058818/cdc042d7-6fe2-4deb-ba21-c9618ceac283?sp=r&sv=2018-11-09&sr=b&spr=https&se=2025-06-16T10%3A59%3A50Z&skoid=96c2d410-5711-43a1-aedd-ab1947aa7ab0&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skt=2025-06-16T10%3A38%3A27Z&ske=2025-06-16T11%3A39%3A18Z&sks=b&skv=2018-11-09&sig=CB0pJZZ3Xw1iNwADRQRuAYOZJWgAm%2FbnsMq3Y1f11B8%3D&jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmVsZWFzZS1hc3NldHMuZ2l0aHVidXNlcmNvbnRlbnQuY29tIiwia2V5Ijoia2V5MSIsImV4cCI6MTc1MDA3MTU5MCwibmJmIjoxNzUwMDcxMjkwLCJwYXRoIjoicmVsZWFzZWFzc2V0cHJvZHVjdGlvbi5ibG9iLmNvcmUud2luZG93cy5uZXQifQ.9Kd0X0-3OOrsQGexGhBv6aiM867IfnE7h1iRQRBRxYE&response-content-disposition=attachment%3B%20filename%3Dtracy.pdf&response-content-type=application%2Foctet-stream#subsection.2.3), which iirc nix doesn't allow. It does say that cache dirs could be used, but I'm not familiar with CPM, so I don't know if it uses an external mechanism to keep up with the amount of times it downloaded things on its own or if it just checks the cache dir for the right directory and didn't have time to mess around with it myself yet
