From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx is broken with uvicorn >0.25
Date: Mon, 25 Mar 2024 16:37:55 +0000
Message-ID: <298719.c2018430293@nixpkgs.nixlore.dev>
In-Reply-To: <298719@nixpkgs.nixlore.dev>
References: <298719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298719#issuecomment-2018430293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean with a fix in the module? The module doesn't configure nginx (and I think it shouldn't) and then I see no other way than pinning uvicorn?

I didn't read the upstream issue carefully but it sounded like setting some environment variables also fixes this.
