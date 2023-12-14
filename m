From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Thu, 14 Dec 2023 12:13:35 +0000
Message-ID: <262152.c1855739503@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1855739503
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is kind of good to go.

It builds a usable bazel 7. The tests do fail, and fixing them would require a lot of effort to either bump their dependencies, or convert them to bzlmod. Happy to merge as-is as long as there are no objections.

@uri-canva Could you have a second look. I just went through all your comments.
