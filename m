From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf is potentially being miscompiled
Date: Tue, 23 Jan 2024 02:55:53 +0000
Message-ID: <282983.c1905205097@nixpkgs.nixlore.dev>
In-Reply-To: <282983@nixpkgs.nixlore.dev>
References: <282983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282983#issuecomment-1905205097
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduced and reported upstream: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=113551

In the meantime maybe consider not building perf with gcc13.
