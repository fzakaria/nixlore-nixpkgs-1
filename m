From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*: Don't remove shell scripts, they are invoked by JetBrains Gateway
Date: Thu, 22 May 2025 12:27:35 +0000
Message-ID: <409655.c2901048218@nixpkgs.nixlore.dev>
In-Reply-To: <409655@nixpkgs.nixlore.dev>
References: <409655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409655#issuecomment-2901048218
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change was made in https://github.com/NixOS/nixpkgs/pull/334777 by  @jamesward - can you share some info on this and your thoughts?

Looking at the change in that pr, I don't think keeping the shell script will do anything wrong. The important part is the dynamic calculation of the launcher path. 

Though James might have more input.
