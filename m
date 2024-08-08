From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] home-assistant: 2024.7.4 -> 2024.8.0
Date: Thu, 08 Aug 2024 22:08:43 +0000
Message-ID: <333095.c2276749510@nixpkgs.nixlore.dev>
In-Reply-To: <333095@nixpkgs.nixlore.dev>
References: <333095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333095#issuecomment-2276749510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm done packaging and fixing stuff for this PR.
The only new dependencies not packaged are

- [x] https://pypi.org/project/dio-chacon-wifi-api/
- [x] https://pypi.org/project/evolutionhttp/
- [x] https://pypi.org/project/aiorussound/

Maybe @fabaff wants to take care of those?
