From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: make validation check a non blocking process
Date: Sat, 21 Oct 2023 02:17:10 +0000
Message-ID: <262388.r1691072680@nixpkgs.nixlore.dev>
In-Reply-To: <262388@nixpkgs.nixlore.dev>
References: <262388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262388#pullrequestreview-1691072680
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion it would be safer to rely on patches in these edge cases. That means for each application that ships an inconsistent/outdated composer.lock, add a patch that brings composer.json and composer.lock into a consistent state.
