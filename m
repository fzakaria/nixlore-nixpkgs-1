From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx is broken with uvicorn >0.25
Date: Mon, 25 Mar 2024 16:29:08 +0000
Message-ID: <298719.c2018410325@nixpkgs.nixlore.dev>
In-Reply-To: <298719@nixpkgs.nixlore.dev>
References: <298719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298719#issuecomment-2018410325
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree a NixOS test would be good.
What do you mean with a fix in the module? The module doesn't configure nginx (and I think it shouldn't) and then I see no other way than pinning uvicorn?
