From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 10:29:53 +0000
Message-ID: <411958.c3031750101@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031750101
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could default numa to false entirely for the moment?

I don't think it's necessary given the scale and severity of the problem. All of his other tests have passed if I understand correctly. It's expected for some features to not work in beta, and disabling/reenabling them later seems like too much in a case like this. I find it acceptable if some things are broken upstream as long as they don't make the service unusable. It gives a good opportunity to discover even more potential issues with it. I would prioritize testing over stability here.
