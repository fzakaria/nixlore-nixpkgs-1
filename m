From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpypi fail with curl 404
Date: Thu, 13 Mar 2025 15:40:39 +0000
Message-ID: <369009.c2721702281@nixpkgs.nixlore.dev>
In-Reply-To: <369009@nixpkgs.nixlore.dev>
References: <369009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369009#issuecomment-2721702281
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like changing pname to lowercase works: 

```diff
   src = fetchPypi {
-    pname = "PyQt5_sip";
+    pname = "pyqt5_sip";
     inherit version;
```
