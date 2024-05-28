From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Laravel: init at 5.8.1
Date: Tue, 28 May 2024 11:17:29 +0000
Message-ID: <314548.r2082475244@nixpkgs.nixlore.dev>
In-Reply-To: <314548@nixpkgs.nixlore.dev>
References: <314548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314548#pullrequestreview-2082475244
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (You still need to install composer separately in order for this to work).

I think that could be solved by wrapping the program. Tried it out by doing https://github.com/yayayayaka/nixpkgs/commit/0e5be5f1ac41d3225cfab827c8840148c45bac86 and seems to work.
