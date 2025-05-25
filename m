From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] task-master-ai: init at 0.15.0
Date: Sun, 25 May 2025 22:30:11 +0000
Message-ID: <410826.c2908126984@nixpkgs.nixlore.dev>
In-Reply-To: <410826@nixpkgs.nixlore.dev>
References: <410826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410826#issuecomment-2908126984
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, probably not the easiest to try, as I think AI keys are obligatory at least for the -ai one, task-master --help should work though

maybe task-master init would also work without keys. in their github they have instructions for cursor/windsurf, my idea w/ packaging this was to use directly the package from nixpkgs as command instead of npm/npx as in the examples
