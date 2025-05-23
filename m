From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigil: 2.4.2 -> 2.5.0
Date: Fri, 23 May 2025 04:00:01 +0000
Message-ID: <409978.c2903174795@nixpkgs.nixlore.dev>
In-Reply-To: <409978@nixpkgs.nixlore.dev>
References: <409978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409978#issuecomment-2903174795
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on x86_64-linux. Errors upon launch with Embedded Python error:
```log
Traceback (most recent call last):

  File "/nix/store/a6jmzzwrc6kdg88zw9ss48f3y8ddf6fh-sigil-2.5.0/share/sigil/python3lib/xmlprocessor.py", line 6, in <module>
    from sigil_bs4.builder._lxml import LXMLTreeBuilderForXML

  File "/nix/store/a6jmzzwrc6kdg88zw9ss48f3y8ddf6fh-sigil-2.5.0/share/sigil/plugin_launchers/python/sigil_bs4/builder/_lxml.py", line 17, in <module>
    from lxml import etree

ModuleNotFoundError: No module named 'lxml'
```
