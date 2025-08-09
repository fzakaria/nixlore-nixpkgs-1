From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glabels: fix build by applying custom fix
Date: Sat, 09 Aug 2025 08:25:31 +0000
Message-ID: <410804.c3170491653@nixpkgs.nixlore.dev>
In-Reply-To: <410804@nixpkgs.nixlore.dev>
References: <410804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410804#issuecomment-3170491653
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the same build error issue today:

```
ui-commands.c:1073:38: error: assignment to 'glMergePropertiesDialog
*' {aka 'struct _glMergePropertiesDialog *'} from incompatible pointer type 'GtkWidget *' {aka 'struct _GtkWidget *'} [->
 1073 |                 window->merge_dialog =
```

Are you trying to get it merged upstream or can we pull this patch?
