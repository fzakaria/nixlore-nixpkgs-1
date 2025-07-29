From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 2.7.3 -> 2.10.5
Date: Tue, 29 Jul 2025 08:53:23 +0000
Message-ID: <396544.c3131364354@nixpkgs.nixlore.dev>
In-Reply-To: <396544@nixpkgs.nixlore.dev>
References: <396544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396544#issuecomment-3131364354
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collinarnett try to rerun the command, I bet it's one of the flaky tests which fails from time to time (sometimes depending on load so you might want to limit max-jobs)
