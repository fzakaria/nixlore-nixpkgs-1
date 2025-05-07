From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpdf2: 2.8.2 -> 2.8.3
Date: Wed, 07 May 2025 13:45:31 +0000
Message-ID: <404863.c2858672347@nixpkgs.nixlore.dev>
In-Reply-To: <404863@nixpkgs.nixlore.dev>
References: <404863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404863#issuecomment-2858672347
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404863`

---
### `x86_64-linux`

  :fast_forward: 16 packages marked as broken and skipped:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- private-gpt
- private-gpt.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :x: 3 packages failed to build:

- open-webui
- open-webui.dist
- tests.testers.testEqualContents.unequalExe

  :white_check_mark: 97 packages built:

- alpaca
- calibre-web
- calibre-web.dist
- cewler
- cewler.dist
- comic-mandown
- comic-mandown.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- home-assistant-custom-components.waste_collection_schedule
- maigret
- maigret.dist
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- pretix
- pretix.dist
- python312Packages.camelot
- python312Packages.camelot.dist
- python312Packages.comicon
- python312Packages.comicon.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.drafthorse
- python312Packages.drafthorse.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.pypdf
- python312Packages.pypdf.dist
- python312Packages.pypdf.doc
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.unstructured-client.dist
- python312Packages.unstructured.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- xml2rfc (python312Packages.xml2rfc)
- xml2rfc.dist (python312Packages.xml2rfc.dist)
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.comicon
- python313Packages.comicon.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.drafthorse
- python313Packages.drafthorse.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.pypdf
- python313Packages.pypdf.dist
- python313Packages.pypdf.doc
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xml2rfc
- python313Packages.xml2rfc.dist
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tocpdf
- tocpdf.dist
- unstructured-api
