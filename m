From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nyxt bundled dependencies
Date: Fri, 02 Aug 2024 06:42:04 +0000
Message-ID: <321845.c2264674832@nixpkgs.nixlore.dev>
In-Reply-To: <321845@nixpkgs.nixlore.dev>
References: <321845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321845#issuecomment-2264674832
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nyxt> ; file: /build/source/_build/slime/swank/sbcl.lisp
nyxt> ; in: DEFUN SWANK/SBCL::MAKE-SOCKET-IO-STREAM
nyxt> ;     (EQ :FD-HANDLER SWANK:*COMMUNICATION-STYLE*)
nyxt> ;
nyxt> ; caught WARNING:
nyxt> ;   undefined variable: SWANK:*COMMUNICATION-STYLE*
nyxt>
nyxt>
nyxt> ; file: /build/source/_build/slime/swank/backend.lisp
nyxt> ; in: SWANK/BACKEND::DEFINTERFACE SWANK/BACKEND:WAIT-FOR-INPUT
nyxt> ;     (ERROR
nyxt> ;      "~s not implemented. Check if ~s = ~s is supported by the implementation."
nyxt> ;      'SWANK/BACKEND:WAIT-FOR-INPUT 'SWANK:*COMMUNICATION-STYLE*
nyxt> ;      SWANK:*COMMUNICATION-STYLE*)
nyxt> ;
nyxt> ; caught WARNING:
nyxt> ;   undefined variable: SWANK:*COMMUNICATION-STYLE*
nyxt>
nyxt>
nyxt> ; file: /build/source/_build/s-xml/src/xml.lisp
nyxt> ; in: DEFUN S-XML:PARSE-ATTRIBUTE-VALUE
nyxt> ;     (IF S-XML:*IGNORE-NAMESPACES*
nyxt> ;         (COPY-SEQ STRING)
nyxt> ;         STRING)
nyxt> ;
nyxt> ; caught WARNING:
nyxt> ;   undefined variable: S-XML:*IGNORE-NAMESPACES*
nyxt>
nyxt>
nyxt> ; file: /build/source/_build/parenscript/src/utils.lisp
nyxt> ; in: DEFUN PARENSCRIPT::JS-TARGET-AT-LEAST
nyxt> ;     (PARENSCRIPT::PARSE-SEMVER PARENSCRIPT:*JS-TARGET-VERSION*)
nyxt> ;
nyxt> ; caught WARNING:
nyxt> ;   undefined variable: PARENSCRIPT:*JS-TARGET-VERSION*
nyxt>
nyxt>
nyxt> ; file: /build/source/_build/sly/contrib/slynk-stickers.lisp
```
