From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: fix build
Date: Fri, 19 Jan 2024 17:17:30 +0000
Message-ID: <282063.c1900794573@nixpkgs.nixlore.dev>
In-Reply-To: <282063@nixpkgs.nixlore.dev>
References: <282063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282063#issuecomment-1900794573
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually did a bisect after seeing your issue, and it turns out that 59048500b27505ef81b13bc0716a2822be616b4e was the commit that broke the build. So maybe just setting nsjail to use an older gcc may be a better solution?
Also probably worth opening an issue in the nsjail repo itself.
