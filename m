From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: 1.8.4 -> 1.8.5
Date: Tue, 26 Mar 2024 14:46:51 +0000
Message-ID: <299165.c2020635619@nixpkgs.nixlore.dev>
In-Reply-To: <299165@nixpkgs.nixlore.dev>
References: <299165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299165#issuecomment-2020635619
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test that is failing looks timing related. ` (notebook.ipynb (last modified 2024-03-26 12:58:54.602161+00:00) is more recent than notebook.py (last modified 2024-03-26 12:58:53.533142+00:00)`

@ofborg build nbqa nbqa.passthru.tests
