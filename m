From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.28.4 -> 1.28.5
Date: Thu, 06 Feb 2025 23:36:53 +0000
Message-ID: <377845.rc1945617933@nixpkgs.nixlore.dev>
In-Reply-To: <377845.rc1939155353@nixpkgs.nixlore.dev>
References: <377845@nixpkgs.nixlore.dev> <377845.rc1939155353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377845#discussion_r1945617933
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
> @@ -18,7 +18,7 @@ python3Packages.buildPythonApplication {
>      owner = "mikf";
>      repo = "gallery-dl";
>      tag = "v${version}";
> -    hash = "sha256-bfE3QUu+ytxd4YkWxsnQ3hTEDE1OgJN8zJxSah2u08I=";
> +    hash = "sha256-kw7QBiwq+Mo8vNWmvWLz8U+IAHHvL4oWJY1IA8VBWQs=";

Hmm, it still works for me?
```console
$ nix-build -A gallery-dl --pure

this derivation will be built:
  /nix/store/x2jajng7naldkmybkvkqaxnanjh0shg5-gallery-dl-1.28.5.drv
building '/nix/store/x2jajng7naldkmybkvkqaxnanjh0shg5-gallery-dl-1.28.5.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/x3m09s0hnw0017hl1iszyyqnw87xvnby-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/test_ytdl.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
<string>:20: UserWarning: Not including file 'data/completion/gallery-dl' since it is not present. Run 'make' to build all automatically generated files.
<string>:20: UserWarning: Not including file 'data/completion/_gallery-dl' since it is not present. Run 'make' to build all automatically generated files.
<string>:20: UserWarning: Not including file 'data/completion/gallery-dl.fish' since it is not present. Run 'make' to build all automatically generated files.
<string>:20: UserWarning: Not including file 'data/man/gallery-dl.1' since it is not present. Run 'make' to build all automatically generated files.
<string>:20: UserWarning: Not including file 'data/man/gallery-dl.conf.5' since it is not present. Run 'make' to build all automatically generated files.
/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:261: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
running egg_info
creating gallery_dl.egg-info
writing gallery_dl.egg-info/PKG-INFO
writing dependency_links to gallery_dl.egg-info/dependency_links.txt
writing entry points to gallery_dl.egg-info/entry_points.txt
writing requirements to gallery_dl.egg-info/requires.txt
writing top-level names to gallery_dl.egg-info/top_level.txt
writing manifest file 'gallery_dl.egg-info/SOURCES.txt'
reading manifest file 'gallery_dl.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'gallery_dl.egg-info/SOURCES.txt'
* Building wheel...
<string>:20: UserWarning: Not including file 'data/completion/gallery-dl' since it is not present. Run 'make' to build all automatically generated files.
<string>:20: UserWarning: Not including file 'data/completion/_gallery-dl' since it is not present. Run 'make' to build all automatically generated files.
<string>:20: UserWarning: Not including file 'data/completion/gallery-dl.fish' since it is not present. Run 'make' to build all automatically generated files.
<string>:20: UserWarning: Not including file 'data/man/gallery-dl.1' since it is not present. Run 'make' to build all automatically generated files.
<string>:20: UserWarning: Not including file 'data/man/gallery-dl.conf.5' since it is not present. Run 'make' to build all automatically generated files.
/nix/store/xch4sx19ibdl7gl9wwya4xa0gsm92d59-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:261: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
running bdist_wheel
running build
running build_py
creating build/lib/gallery_dl
copying gallery_dl/update.py -> build/lib/gallery_dl
copying gallery_dl/cookies.py -> build/lib/gallery_dl
copying gallery_dl/exception.py -> build/lib/gallery_dl
copying gallery_dl/formatter.py -> build/lib/gallery_dl
copying gallery_dl/config.py -> build/lib/gallery_dl
copying gallery_dl/version.py -> build/lib/gallery_dl
copying gallery_dl/option.py -> build/lib/gallery_dl
copying gallery_dl/ytdl.py -> build/lib/gallery_dl
copying gallery_dl/util.py -> build/lib/gallery_dl
copying gallery_dl/aes.py -> build/lib/gallery_dl
copying gallery_dl/job.py -> build/lib/gallery_dl
copying gallery_dl/cache.py -> build/lib/gallery_dl
copying gallery_dl/actions.py -> build/lib/gallery_dl
copying gallery_dl/__init__.py -> build/lib/gallery_dl
copying gallery_dl/text.py -> build/lib/gallery_dl
copying gallery_dl/archive.py -> build/lib/gallery_dl
copying gallery_dl/path.py -> build/lib/gallery_dl
copying gallery_dl/__main__.py -> build/lib/gallery_dl
copying gallery_dl/output.py -> build/lib/gallery_dl
copying gallery_dl/oauth.py -> build/lib/gallery_dl
creating build/lib/gallery_dl/extractor
copying gallery_dl/extractor/khinsider.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/fapello.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/tapas.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/2chan.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hiperdex.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/luscious.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/unsplash.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/flickr.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/2ch.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/bbc.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/catbox.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/wikimedia.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/agnph.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/senmanga.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/8muses.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mangaread.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/lolisafe.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/scrolller.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/bunkr.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/cyberdrop.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mangasee.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/reactor.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/gofile.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/soundgasm.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/architizer.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/xvideos.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/fapachi.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hentaifox.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/itchio.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/aryion.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/tumblr.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/urlshortener.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/newgrounds.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/imgth.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/poipiku.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/readcomiconline.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/desktopography.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/steamgriddb.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/sankakucomplex.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/2chen.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/gelbooru_v02.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/pexels.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/shopify.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/keenspot.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/ytdl.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/fantia.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/myhentaigallery.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/jschan.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/behance.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/sankaku.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/livedoor.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/artstation.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/szurubooru.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/cien.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/piczel.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/civitai.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/twibooru.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/blogger.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/issuu.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mastodon.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/imagebam.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/rule34us.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/recursive.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mangahere.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/4chanarchives.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/plurk.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/vsco.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/foolslide.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/generic.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/8chan.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/wallhaven.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/tsumino.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/warosu.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/4chan.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/boosty.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/naver.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/imagehosts.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/urlgalleries.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/e621.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/directlink.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/__init__.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/rule34vault.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/vichan.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/subscribestar.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/pornhub.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/booru.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/everia.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/message.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/smugmug.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/shimmie2.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/pinterest.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/kemonoparty.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mangakakalot.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/telegraph.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/nsfwalbum.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/furaffinity.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/lynxchan.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/exhentai.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/pixnet.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/slideshare.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/35photo.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/imgbb.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/lofter.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/facebook.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/idolcomplex.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/nijie.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/chevereto.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/weibo.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/wikiart.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/postmill.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/vk.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/webmshare.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hentaihere.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/seiga.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/rule34xyz.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/batoto.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/yiffverse.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/imgbox.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/zerochan.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/slickpic.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hitomi.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/skeb.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/uploadir.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/lexica.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hentainexus.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/3dbooru.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/foolfuuka.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/common.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/komikcast.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/nozomi.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/poringa.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/patreon.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/webtoons.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/redgifs.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/twitter.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/philomena.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/itaku.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/fanbox.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/weebcentral.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/danbooru.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/weasyl.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/speakerdeck.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/moebooru.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/bilibili.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/noop.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/naverwebtoon.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/tmohentai.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/nhentai.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/dynastyscans.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/kabeuchi.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/pornpics.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/500px.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hentai2read.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/deviantart.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/instagram.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/simplyhentai.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mangoxo.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/inkbunny.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/vanillarock.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/lightroom.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/misskey.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/bluesky.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/comicvine.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/fuskator.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/pillowfort.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/saint.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/motherless.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hatenablog.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/toyhouse.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/wallpapercave.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mangapark.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mangadex.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/pixiv.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/vipergirls.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/nitter.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/tcbscans.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/mangafox.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/adultempire.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/tumblrgallery.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/xfolio.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/nekohouse.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/reddit.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/gelbooru.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/gelbooru_v01.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/erome.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/picarto.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/paheal.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/imgur.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/sexcom.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hentaicosplays.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/zzup.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hotleak.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/manganelo.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/myportfolio.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/imagechest.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/oauth.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/pixeldrain.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/4archive.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/realbooru.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/photovogue.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/lensdump.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hentaihand.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/ao3.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/wikifeet.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/hentaifoundry.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/imagefap.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/koharu.py -> build/lib/gallery_dl/extractor
copying gallery_dl/extractor/xhamster.py -> build/lib/gallery_dl/extractor
creating build/lib/gallery_dl/downloader
copying gallery_dl/downloader/ytdl.py -> build/lib/gallery_dl/downloader
copying gallery_dl/downloader/__init__.py -> build/lib/gallery_dl/downloader
copying gallery_dl/downloader/common.py -> build/lib/gallery_dl/downloader
copying gallery_dl/downloader/http.py -> build/lib/gallery_dl/downloader
copying gallery_dl/downloader/text.py -> build/lib/gallery_dl/downloader
creating build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/metadata.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/rename.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/exec.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/classify.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/__init__.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/hash.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/zip.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/ugoira.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/common.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/python.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/mtime.py -> build/lib/gallery_dl/postprocessor
copying gallery_dl/postprocessor/compare.py -> build/lib/gallery_dl/postprocessor
installing to build/bdist.macosx-11.3-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-11.3-arm64/wheel
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl
copying build/lib/gallery_dl/update.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/cookies.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/exception.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/formatter.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/config.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/version.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/option.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/ytdl.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/util.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/aes.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/job.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/metadata.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/rename.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/exec.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/classify.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/hash.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/zip.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/ugoira.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/common.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/python.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/mtime.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/postprocessor/compare.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/postprocessor
copying build/lib/gallery_dl/cache.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/actions.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl/downloader
copying build/lib/gallery_dl/downloader/ytdl.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/downloader
copying build/lib/gallery_dl/downloader/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/downloader
copying build/lib/gallery_dl/downloader/common.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/downloader
copying build/lib/gallery_dl/downloader/http.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/downloader
copying build/lib/gallery_dl/downloader/text.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/downloader
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl/extractor
copying build/lib/gallery_dl/extractor/khinsider.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/fapello.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/tapas.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/2chan.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hiperdex.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/luscious.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/unsplash.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/flickr.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/2ch.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/bbc.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/catbox.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/wikimedia.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/agnph.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/senmanga.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/8muses.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mangaread.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/lolisafe.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/scrolller.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/bunkr.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/cyberdrop.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mangasee.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/reactor.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/gofile.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/soundgasm.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/architizer.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/xvideos.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/fapachi.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hentaifox.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/itchio.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/aryion.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/tumblr.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/urlshortener.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/newgrounds.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/imgth.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/poipiku.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/readcomiconline.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/desktopography.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/steamgriddb.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/sankakucomplex.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/2chen.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/gelbooru_v02.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/pexels.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/shopify.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/keenspot.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/ytdl.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/fantia.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/myhentaigallery.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/jschan.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/behance.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/sankaku.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/livedoor.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/artstation.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/szurubooru.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/cien.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/piczel.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/civitai.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/twibooru.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/blogger.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/issuu.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mastodon.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/imagebam.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/rule34us.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/recursive.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mangahere.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/4chanarchives.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/plurk.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/vsco.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/foolslide.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/generic.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/8chan.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/wallhaven.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/tsumino.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/warosu.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/4chan.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/boosty.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/naver.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/imagehosts.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/urlgalleries.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/e621.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/directlink.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/rule34vault.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/vichan.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/subscribestar.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/pornhub.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/booru.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/everia.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/message.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/smugmug.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/shimmie2.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/pinterest.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/kemonoparty.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mangakakalot.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/telegraph.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/nsfwalbum.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/furaffinity.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/lynxchan.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/exhentai.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/pixnet.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/slideshare.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/35photo.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/imgbb.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/lofter.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/facebook.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/idolcomplex.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/nijie.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/chevereto.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/weibo.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/wikiart.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/postmill.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/vk.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/webmshare.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hentaihere.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/seiga.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/rule34xyz.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/batoto.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/yiffverse.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/imgbox.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/zerochan.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/slickpic.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hitomi.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/skeb.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/uploadir.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/lexica.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hentainexus.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/3dbooru.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/foolfuuka.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/common.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/komikcast.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/nozomi.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/poringa.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/patreon.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/webtoons.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/redgifs.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/twitter.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/philomena.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/itaku.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/fanbox.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/weebcentral.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/danbooru.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/weasyl.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/speakerdeck.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/moebooru.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/bilibili.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/noop.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/naverwebtoon.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/tmohentai.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/nhentai.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/dynastyscans.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/kabeuchi.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/pornpics.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/500px.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hentai2read.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/deviantart.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/instagram.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/simplyhentai.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mangoxo.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/inkbunny.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/vanillarock.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/lightroom.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/misskey.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/bluesky.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/comicvine.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/fuskator.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/pillowfort.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/saint.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/motherless.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hatenablog.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/toyhouse.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/wallpapercave.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mangapark.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mangadex.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/pixiv.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/vipergirls.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/nitter.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/tcbscans.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/mangafox.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/adultempire.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/tumblrgallery.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/xfolio.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/nekohouse.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/reddit.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/gelbooru.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/gelbooru_v01.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/erome.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/picarto.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/paheal.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/imgur.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/sexcom.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hentaicosplays.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/zzup.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hotleak.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/manganelo.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/myportfolio.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/imagechest.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/oauth.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/pixeldrain.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/4archive.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/realbooru.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/photovogue.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/lensdump.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hentaihand.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/ao3.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/wikifeet.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/hentaifoundry.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/imagefap.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/koharu.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/extractor/xhamster.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl/extractor
copying build/lib/gallery_dl/text.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/archive.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/path.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/__main__.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/output.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
copying build/lib/gallery_dl/oauth.py -> build/bdist.macosx-11.3-arm64/wheel/./gallery_dl
running install_data
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl-1.28.5.data/data
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl-1.28.5.data/data/share/bash-completion/completions
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl-1.28.5.data/data/share/zsh/site-functions
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl-1.28.5.data/data/share/fish/vendor_completions.d
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl-1.28.5.data/data/share/man/man1
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl-1.28.5.data/data/share/man/man5
running install_egg_info
running egg_info
writing gallery_dl.egg-info/PKG-INFO
writing dependency_links to gallery_dl.egg-info/dependency_links.txt
writing entry points to gallery_dl.egg-info/entry_points.txt
writing requirements to gallery_dl.egg-info/requires.txt
writing top-level names to gallery_dl.egg-info/top_level.txt
reading manifest file 'gallery_dl.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'gallery_dl.egg-info/SOURCES.txt'
Copying gallery_dl.egg-info to build/bdist.macosx-11.3-arm64/wheel/./gallery_dl-1.28.5-py3.12.egg-info
running install_scripts
creating build/bdist.macosx-11.3-arm64/wheel/gallery_dl-1.28.5.dist-info/WHEEL
creating '/private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/dist/.tmp-sn5dbbc1/gallery_dl-1.28.5-py3-none-any.whl' and adding 'build/bdist.macosx-11.3-arm64/wheel' to it
adding 'gallery_dl/__init__.py'
adding 'gallery_dl/__main__.py'
adding 'gallery_dl/actions.py'
adding 'gallery_dl/aes.py'
adding 'gallery_dl/archive.py'
adding 'gallery_dl/cache.py'
adding 'gallery_dl/config.py'
adding 'gallery_dl/cookies.py'
adding 'gallery_dl/exception.py'
adding 'gallery_dl/formatter.py'
adding 'gallery_dl/job.py'
adding 'gallery_dl/oauth.py'
adding 'gallery_dl/option.py'
adding 'gallery_dl/output.py'
adding 'gallery_dl/path.py'
adding 'gallery_dl/text.py'
adding 'gallery_dl/update.py'
adding 'gallery_dl/util.py'
adding 'gallery_dl/version.py'
adding 'gallery_dl/ytdl.py'
adding 'gallery_dl/downloader/__init__.py'
adding 'gallery_dl/downloader/common.py'
adding 'gallery_dl/downloader/http.py'
adding 'gallery_dl/downloader/text.py'
adding 'gallery_dl/downloader/ytdl.py'
adding 'gallery_dl/extractor/2ch.py'
adding 'gallery_dl/extractor/2chan.py'
adding 'gallery_dl/extractor/2chen.py'
adding 'gallery_dl/extractor/35photo.py'
adding 'gallery_dl/extractor/3dbooru.py'
adding 'gallery_dl/extractor/4archive.py'
adding 'gallery_dl/extractor/4chan.py'
adding 'gallery_dl/extractor/4chanarchives.py'
adding 'gallery_dl/extractor/500px.py'
adding 'gallery_dl/extractor/8chan.py'
adding 'gallery_dl/extractor/8muses.py'
adding 'gallery_dl/extractor/__init__.py'
adding 'gallery_dl/extractor/adultempire.py'
adding 'gallery_dl/extractor/agnph.py'
adding 'gallery_dl/extractor/ao3.py'
adding 'gallery_dl/extractor/architizer.py'
adding 'gallery_dl/extractor/artstation.py'
adding 'gallery_dl/extractor/aryion.py'
adding 'gallery_dl/extractor/batoto.py'
adding 'gallery_dl/extractor/bbc.py'
adding 'gallery_dl/extractor/behance.py'
adding 'gallery_dl/extractor/bilibili.py'
adding 'gallery_dl/extractor/blogger.py'
adding 'gallery_dl/extractor/bluesky.py'
adding 'gallery_dl/extractor/booru.py'
adding 'gallery_dl/extractor/boosty.py'
adding 'gallery_dl/extractor/bunkr.py'
adding 'gallery_dl/extractor/catbox.py'
adding 'gallery_dl/extractor/chevereto.py'
adding 'gallery_dl/extractor/cien.py'
adding 'gallery_dl/extractor/civitai.py'
adding 'gallery_dl/extractor/comicvine.py'
adding 'gallery_dl/extractor/common.py'
adding 'gallery_dl/extractor/cyberdrop.py'
adding 'gallery_dl/extractor/danbooru.py'
adding 'gallery_dl/extractor/desktopography.py'
adding 'gallery_dl/extractor/deviantart.py'
adding 'gallery_dl/extractor/directlink.py'
adding 'gallery_dl/extractor/dynastyscans.py'
adding 'gallery_dl/extractor/e621.py'
adding 'gallery_dl/extractor/erome.py'
adding 'gallery_dl/extractor/everia.py'
adding 'gallery_dl/extractor/exhentai.py'
adding 'gallery_dl/extractor/facebook.py'
adding 'gallery_dl/extractor/fanbox.py'
adding 'gallery_dl/extractor/fantia.py'
adding 'gallery_dl/extractor/fapachi.py'
adding 'gallery_dl/extractor/fapello.py'
adding 'gallery_dl/extractor/flickr.py'
adding 'gallery_dl/extractor/foolfuuka.py'
adding 'gallery_dl/extractor/foolslide.py'
adding 'gallery_dl/extractor/furaffinity.py'
adding 'gallery_dl/extractor/fuskator.py'
adding 'gallery_dl/extractor/gelbooru.py'
adding 'gallery_dl/extractor/gelbooru_v01.py'
adding 'gallery_dl/extractor/gelbooru_v02.py'
adding 'gallery_dl/extractor/generic.py'
adding 'gallery_dl/extractor/gofile.py'
adding 'gallery_dl/extractor/hatenablog.py'
adding 'gallery_dl/extractor/hentai2read.py'
adding 'gallery_dl/extractor/hentaicosplays.py'
adding 'gallery_dl/extractor/hentaifoundry.py'
adding 'gallery_dl/extractor/hentaifox.py'
adding 'gallery_dl/extractor/hentaihand.py'
adding 'gallery_dl/extractor/hentaihere.py'
adding 'gallery_dl/extractor/hentainexus.py'
adding 'gallery_dl/extractor/hiperdex.py'
adding 'gallery_dl/extractor/hitomi.py'
adding 'gallery_dl/extractor/hotleak.py'
adding 'gallery_dl/extractor/idolcomplex.py'
adding 'gallery_dl/extractor/imagebam.py'
adding 'gallery_dl/extractor/imagechest.py'
adding 'gallery_dl/extractor/imagefap.py'
adding 'gallery_dl/extractor/imagehosts.py'
adding 'gallery_dl/extractor/imgbb.py'
adding 'gallery_dl/extractor/imgbox.py'
adding 'gallery_dl/extractor/imgth.py'
adding 'gallery_dl/extractor/imgur.py'
adding 'gallery_dl/extractor/inkbunny.py'
adding 'gallery_dl/extractor/instagram.py'
adding 'gallery_dl/extractor/issuu.py'
adding 'gallery_dl/extractor/itaku.py'
adding 'gallery_dl/extractor/itchio.py'
adding 'gallery_dl/extractor/jschan.py'
adding 'gallery_dl/extractor/kabeuchi.py'
adding 'gallery_dl/extractor/keenspot.py'
adding 'gallery_dl/extractor/kemonoparty.py'
adding 'gallery_dl/extractor/khinsider.py'
adding 'gallery_dl/extractor/koharu.py'
adding 'gallery_dl/extractor/komikcast.py'
adding 'gallery_dl/extractor/lensdump.py'
adding 'gallery_dl/extractor/lexica.py'
adding 'gallery_dl/extractor/lightroom.py'
adding 'gallery_dl/extractor/livedoor.py'
adding 'gallery_dl/extractor/lofter.py'
adding 'gallery_dl/extractor/lolisafe.py'
adding 'gallery_dl/extractor/luscious.py'
adding 'gallery_dl/extractor/lynxchan.py'
adding 'gallery_dl/extractor/mangadex.py'
adding 'gallery_dl/extractor/mangafox.py'
adding 'gallery_dl/extractor/mangahere.py'
adding 'gallery_dl/extractor/mangakakalot.py'
adding 'gallery_dl/extractor/manganelo.py'
adding 'gallery_dl/extractor/mangapark.py'
adding 'gallery_dl/extractor/mangaread.py'
adding 'gallery_dl/extractor/mangasee.py'
adding 'gallery_dl/extractor/mangoxo.py'
adding 'gallery_dl/extractor/mastodon.py'
adding 'gallery_dl/extractor/message.py'
adding 'gallery_dl/extractor/misskey.py'
adding 'gallery_dl/extractor/moebooru.py'
adding 'gallery_dl/extractor/motherless.py'
adding 'gallery_dl/extractor/myhentaigallery.py'
adding 'gallery_dl/extractor/myportfolio.py'
adding 'gallery_dl/extractor/naver.py'
adding 'gallery_dl/extractor/naverwebtoon.py'
adding 'gallery_dl/extractor/nekohouse.py'
adding 'gallery_dl/extractor/newgrounds.py'
adding 'gallery_dl/extractor/nhentai.py'
adding 'gallery_dl/extractor/nijie.py'
adding 'gallery_dl/extractor/nitter.py'
adding 'gallery_dl/extractor/noop.py'
adding 'gallery_dl/extractor/nozomi.py'
adding 'gallery_dl/extractor/nsfwalbum.py'
adding 'gallery_dl/extractor/oauth.py'
adding 'gallery_dl/extractor/paheal.py'
adding 'gallery_dl/extractor/patreon.py'
adding 'gallery_dl/extractor/pexels.py'
adding 'gallery_dl/extractor/philomena.py'
adding 'gallery_dl/extractor/photovogue.py'
adding 'gallery_dl/extractor/picarto.py'
adding 'gallery_dl/extractor/piczel.py'
adding 'gallery_dl/extractor/pillowfort.py'
adding 'gallery_dl/extractor/pinterest.py'
adding 'gallery_dl/extractor/pixeldrain.py'
adding 'gallery_dl/extractor/pixiv.py'
adding 'gallery_dl/extractor/pixnet.py'
adding 'gallery_dl/extractor/plurk.py'
adding 'gallery_dl/extractor/poipiku.py'
adding 'gallery_dl/extractor/poringa.py'
adding 'gallery_dl/extractor/pornhub.py'
adding 'gallery_dl/extractor/pornpics.py'
adding 'gallery_dl/extractor/postmill.py'
adding 'gallery_dl/extractor/reactor.py'
adding 'gallery_dl/extractor/readcomiconline.py'
adding 'gallery_dl/extractor/realbooru.py'
adding 'gallery_dl/extractor/recursive.py'
adding 'gallery_dl/extractor/reddit.py'
adding 'gallery_dl/extractor/redgifs.py'
adding 'gallery_dl/extractor/rule34us.py'
adding 'gallery_dl/extractor/rule34vault.py'
adding 'gallery_dl/extractor/rule34xyz.py'
adding 'gallery_dl/extractor/saint.py'
adding 'gallery_dl/extractor/sankaku.py'
adding 'gallery_dl/extractor/sankakucomplex.py'
adding 'gallery_dl/extractor/scrolller.py'
adding 'gallery_dl/extractor/seiga.py'
adding 'gallery_dl/extractor/senmanga.py'
adding 'gallery_dl/extractor/sexcom.py'
adding 'gallery_dl/extractor/shimmie2.py'
adding 'gallery_dl/extractor/shopify.py'
adding 'gallery_dl/extractor/simplyhentai.py'
adding 'gallery_dl/extractor/skeb.py'
adding 'gallery_dl/extractor/slickpic.py'
adding 'gallery_dl/extractor/slideshare.py'
adding 'gallery_dl/extractor/smugmug.py'
adding 'gallery_dl/extractor/soundgasm.py'
adding 'gallery_dl/extractor/speakerdeck.py'
adding 'gallery_dl/extractor/steamgriddb.py'
adding 'gallery_dl/extractor/subscribestar.py'
adding 'gallery_dl/extractor/szurubooru.py'
adding 'gallery_dl/extractor/tapas.py'
adding 'gallery_dl/extractor/tcbscans.py'
adding 'gallery_dl/extractor/telegraph.py'
adding 'gallery_dl/extractor/tmohentai.py'
adding 'gallery_dl/extractor/toyhouse.py'
adding 'gallery_dl/extractor/tsumino.py'
adding 'gallery_dl/extractor/tumblr.py'
adding 'gallery_dl/extractor/tumblrgallery.py'
adding 'gallery_dl/extractor/twibooru.py'
adding 'gallery_dl/extractor/twitter.py'
adding 'gallery_dl/extractor/unsplash.py'
adding 'gallery_dl/extractor/uploadir.py'
adding 'gallery_dl/extractor/urlgalleries.py'
adding 'gallery_dl/extractor/urlshortener.py'
adding 'gallery_dl/extractor/vanillarock.py'
adding 'gallery_dl/extractor/vichan.py'
adding 'gallery_dl/extractor/vipergirls.py'
adding 'gallery_dl/extractor/vk.py'
adding 'gallery_dl/extractor/vsco.py'
adding 'gallery_dl/extractor/wallhaven.py'
adding 'gallery_dl/extractor/wallpapercave.py'
adding 'gallery_dl/extractor/warosu.py'
adding 'gallery_dl/extractor/weasyl.py'
adding 'gallery_dl/extractor/webmshare.py'
adding 'gallery_dl/extractor/webtoons.py'
adding 'gallery_dl/extractor/weebcentral.py'
adding 'gallery_dl/extractor/weibo.py'
adding 'gallery_dl/extractor/wikiart.py'
adding 'gallery_dl/extractor/wikifeet.py'
adding 'gallery_dl/extractor/wikimedia.py'
adding 'gallery_dl/extractor/xfolio.py'
adding 'gallery_dl/extractor/xhamster.py'
adding 'gallery_dl/extractor/xvideos.py'
adding 'gallery_dl/extractor/yiffverse.py'
adding 'gallery_dl/extractor/ytdl.py'
adding 'gallery_dl/extractor/zerochan.py'
adding 'gallery_dl/extractor/zzup.py'
adding 'gallery_dl/postprocessor/__init__.py'
adding 'gallery_dl/postprocessor/classify.py'
adding 'gallery_dl/postprocessor/common.py'
adding 'gallery_dl/postprocessor/compare.py'
adding 'gallery_dl/postprocessor/exec.py'
adding 'gallery_dl/postprocessor/hash.py'
adding 'gallery_dl/postprocessor/metadata.py'
adding 'gallery_dl/postprocessor/mtime.py'
adding 'gallery_dl/postprocessor/python.py'
adding 'gallery_dl/postprocessor/rename.py'
adding 'gallery_dl/postprocessor/ugoira.py'
adding 'gallery_dl/postprocessor/zip.py'
adding 'gallery_dl-1.28.5.dist-info/LICENSE'
adding 'gallery_dl-1.28.5.dist-info/METADATA'
adding 'gallery_dl-1.28.5.dist-info/WHEEL'
adding 'gallery_dl-1.28.5.dist-info/entry_points.txt'
adding 'gallery_dl-1.28.5.dist-info/top_level.txt'
adding 'gallery_dl-1.28.5.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built gallery_dl-1.28.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gallery_dl-1.28.5-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed gallery_dl-1.28.5-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/ in /nix/store/nvxmpjqbznz6c4830nhk66ivs457wr3a-gallery-dl-1.28.5...
patching script interpreter paths in /nix/store/nvxmpjqbznz6c4830nhk66ivs457wr3a-gallery-dl-1.28.5
stripping (with command strip and flags -S) in  /nix/store/nvxmpjqbznz6c4830nhk66ivs457wr3a-gallery-dl-1.28.5/lib /nix/store/nvxmpjqbznz6c4830nhk66ivs457wr3a-gallery-dl-1.28.5/bin
checking for references to /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/ in /nix/store/7y1v2rmsr3ag95k35mvgr0b8a739v3cn-gallery-dl-1.28.5-dist...
patching script interpreter paths in /nix/store/7y1v2rmsr3ag95k35mvgr0b8a739v3cn-gallery-dl-1.28.5-dist
Rewriting #!/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/bin/python3.12 to #!/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8
wrapping `/nix/store/nvxmpjqbznz6c4830nhk66ivs457wr3a-gallery-dl-1.28.5/bin/gallery-dl'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: gallery_dl
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0
rootdir: /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source
configfile: pyproject.toml
collected 240 items / 2 deselected / 238 selected

test/test_cache.py .............                                         [  5%]
test/test_config.py ...........                                          [ 10%]
test/test_cookies.py .........                                           [ 13%]
test/test_extractor.py ...............                                   [ 20%]
test/test_formatter.py ...............................                   [ 33%]
test/test_job.py ...............                                         [ 39%]
test/test_oauth.py ss.....s                                              [ 42%]
test/test_output.py ..........                                           [ 47%]
test/test_postprocessor.py ............................................. [ 65%]
..........                                                               [ 70%]
test/test_text.py ......................                                 [ 79%]
test/test_util.py .................................................      [100%]

=============================== warnings summary ===============================
test/test_job.py:357
  /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/test/test_job.py:357: PytestCollectionWarning: cannot collect test class 'TestExtractor' because it has a __init__ constructor (from: test/test_job.py)
    class TestExtractor(Extractor):

test/test_job.py:390
  /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/test/test_job.py:390: PytestCollectionWarning: cannot collect test class 'TestExtractorParent' because it has a __init__ constructor (from: test/test_job.py)
    class TestExtractorParent(Extractor):

test/test_job.py:406
  /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/test/test_job.py:406: PytestCollectionWarning: cannot collect test class 'TestExtractorException' because it has a __init__ constructor (from: test/test_job.py)
    class TestExtractorException(Extractor):

test/test_job.py:415
  /private/tmp/nix-build-gallery-dl-1.28.5.drv-0/source/test/test_job.py:415: PytestCollectionWarning: cannot collect test class 'TestExtractorAlt' because it has a __init__ constructor (from: test/test_job.py)
    class TestExtractorAlt(Extractor):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========== 235 passed, 3 skipped, 2 deselected, 4 warnings in 2.04s ===========
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/nvxmpjqbznz6c4830nhk66ivs457wr3a-gallery-dl-1.28.5
```
