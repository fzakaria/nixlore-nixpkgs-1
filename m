From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Tue, 31 Dec 2024 15:27:04 +0000
Message-ID: <367594.c2566535590@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#issuecomment-2566535590
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good – is there a reason not to default to Accelerate for Darwin though since apparently it’s what upstream defaults to and tests in CI? (And also maybe the last commit should be squashed into the first one given the different approach?)

I left openblas because it works on linux and that's what this was using before the SDK refactor and we've seen some sketchy Accelerate behavior so it seemed like a safer option. not married to the choice tho
