From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php84: init at 8.4.0alpha1
Date: Fri, 05 Jul 2024 22:14:33 +0000
Message-ID: <324831.c2211464609@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831#issuecomment-2211464609
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh noticed just now, apcu on 8.4[1] apcu fails on tests:

```
=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
APC: apcu_entry (exception) [tests/apc_entry_002.phpt]
=====================================================================
```

[1] I'm still somehow used to typing 7.4 here oO
