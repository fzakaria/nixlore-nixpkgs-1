From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitlab-rails console` fails with "Peer authentication failed for user "gitlab" (PG::ConnectionBad)"
Date: Mon, 08 Jan 2024 18:54:27 +0000
Message-ID: <277488.c1881648373@nixpkgs.nixlore.dev>
In-Reply-To: <277488@nixpkgs.nixlore.dev>
References: <277488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277488#issuecomment-1881648373
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't reproduce with `release-23.11`:

```console
# sudo -u gitlab gitlab-rails console
[... unrelated warnings omitted ...]
--------------------------------------------------------------------------------
 Ruby:         ruby 3.1.4p223 (2023-03-30 revision 957bb7cb81) [x86_64-linux]
 GitLab:       16.5.3-ee (Unknown) EE
 GitLab Shell: 14.29.0
 PostgreSQL:   15.5
------------------------------------------------------------[ booted in 98.84s ]
Loading production environment (Rails 7.0.8)
irb(main):001:0>
```

Have you started `gitlab-rails` as the `gitlab` user?
