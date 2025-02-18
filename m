From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stremio: Likely incorrectly labeled as MIT (has proprietary code)
Date: Tue, 18 Feb 2025 13:36:15 +0000
Message-ID: <383107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383107
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stremio package is seemingly incorrently labeled as open source/MIT.  
 
While most of the components (including the core and the shell) are open, the (4.x versions of the) server.js library, which actually provides the streaming server, contain proprietary code/or it's licensing is extremely unclear.

(the MIT header that can be seen on top only applies to one of the bundled dependencies of the library, not the entire server.js itself, which has been the source of confusion on the Reddit thread linked in the comment)

> To note, the only reason why the streaming server is published in readable form is for security and privacy audits

Maintainers:
@abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383107
