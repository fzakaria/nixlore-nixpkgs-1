From: "Lindenk" <Lindenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Tue, 03 Jun 2025 16:07:36 +0000
Message-ID: <413498.c2936141908@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2936141908
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Searching for users which [disable createDatabase on GitHub](https://github.com/search?q=language%3Anix+%22services.forgejo%22+AND+%22enable+%3D+true%3B%22+AND+%22createDatabase+%3D+false%3B%22&type=code) gives 16 results.
> While searching for matches which [don't disable it](https://github.com/search?q=language%3Anix+%22services.forgejo%22+AND+%22enable+%3D+true%3B%22+AND+%28NOT+%22createDatabase+%3D+false%3B%22%29&type=code) gives 300 results.

Whether or not it's common to host the database on the same system is irrelevant when the issue is data loss. It's also entirely possible many of those results don't even realize they have it enabled
