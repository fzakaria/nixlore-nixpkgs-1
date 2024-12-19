From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.17 -> 0.2.3
Date: Thu, 19 Dec 2024 22:05:27 +0000
Message-ID: <359621.c2555853410@nixpkgs.nixlore.dev>
In-Reply-To: <359621@nixpkgs.nixlore.dev>
References: <359621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359621#issuecomment-2555853410
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jcdickinson disable the grid tests fixed for you? Will give a try but looks everything is connected to the resize fn not working properly in the sandbox 

Yeah, I ran the tests without parallelism plus --nocapture and it consistently crashed on those. Disabling them resulted in a complete build.
