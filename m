From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab fails to create backups
Date: Tue, 31 Oct 2023 05:07:58 +0000
Message-ID: <264392.c1786454667@nixpkgs.nixlore.dev>
In-Reply-To: <264392@nixpkgs.nixlore.dev>
References: <264392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264392#issuecomment-1786454667
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know Ruby at all but [this](https://gitlab.com/gitlab-org/gitlab/-/blob/v16.4.1-ee/lib/gitlab/backup_logger.rb?ref_type=tags#L4) looks like the backup logger is always the JSON logger, which is the thing that I changed in my PR to make it work for me. I'm at a loss for how this could be working in the NixOS test.
