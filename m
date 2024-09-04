From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: 2.2.3 -> 2.2.5
Date: Wed, 04 Sep 2024 20:00:01 +0000
Message-ID: <338434.c2329866486@nixpkgs.nixlore.dev>
In-Reply-To: <338434@nixpkgs.nixlore.dev>
References: <338434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338434#issuecomment-2329866486
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird I got build failures:
```
paperwork-backend> ........Failed to convert file:///build/tmpo3_b8z_m/some_doc/doc.docx (application/vnd.openxmlformats-officedocument.wordprocessingml.document) to file:///build/tmpc577lo4d/doc.pdf|file:///build/tmpo3_b8z_m/some_doc/doc.pdf (PDF)
paperwork-backend> Command was: ['/nix/store/paxclqvrqkcwz15f71607mki7cdqnsdi-libreoffice-24.2.5.2-wrapped/bin/libreoffice', '--nocrashreport', '--nodefault', '--nofirststartwizard', '--nolockcheck', '--nologo', '--norestore', '--headless', '--convert-to', 'pdf', '--outdir', '/build/tmpc577lo4d', '/build/tmpc577lo4d/doc.docx']
paperwork-backend> LibreOffice stdout: b''
paperwork-backend> LibreOffice stderr: b'mkdir: cannot create directory \xe2\x80\x98/run/user\xe2\x80\x99: Permission denied\n'
paperwork-backend> FFailed to convert file:///build/tmp0cgustrr/some_doc/doc.docx (application/vnd.openxmlformats-officedocument.wordprocessingml.document) to file:///build/tmprnun14aq/doc.pdf|file:///build/tmp0cgustrr/some_doc/doc.pdf (PDF)
paperwork-backend> Command was: ['/nix/store/paxclqvrqkcwz15f71607mki7cdqnsdi-libreoffice-24.2.5.2-wrapped/bin/libreoffice', '--nocrashreport', '--nodefault', '--nofirststartwizard', '--nolockcheck', '--nologo', '--norestore', '--headless', '--convert-to', 'pdf', '--outdir', '/build/tmprnun14aq', '/build/tmprnun14aq/doc.docx']
paperwork-backend> LibreOffice stdout: b''
paperwork-backend> LibreOffice stderr: b'mkdir: cannot create directory \xe2\x80\x98/run/user\xe2\x80\x99: Permission denied\n'
```
