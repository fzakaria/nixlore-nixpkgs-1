From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init-script-builder fix build
Date: Tue, 21 Jan 2025 13:25:15 +0000
Message-ID: <375160.c2604731083@nixpkgs.nixlore.dev>
In-Reply-To: <375160@nixpkgs.nixlore.dev>
References: <375160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375160#issuecomment-2604731083
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing it @yuyuyureka and thanks for reviewing @wolfgangwalther.

I do think this is a win for `replaceVars`'s semantics, even though there was a bit of breakage, because this unsubstituted variable was absolutely a bug.
