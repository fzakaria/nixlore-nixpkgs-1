From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python2.7-wheel
Date: Sat, 18 Nov 2023 15:42:46 +0000
Message-ID: <268297.c1817541247@nixpkgs.nixlore.dev>
In-Reply-To: <268297@nixpkgs.nixlore.dev>
References: <268297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268297#issuecomment-1817541247
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pip` also fails to build with a similar error.
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
unpacking sources
unpacking source archive /nix/store/rcaww7b3hmcnslb58fvp5wnkmr75c257-pip-20.3.4-source
source root is pip-20.3.4-source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file pip-20.3.4-source/tox.ini
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/pip
copying src/pip/__main__.py -> build/lib/pip
copying src/pip/__init__.py -> build/lib/pip
creating build/lib/pip/_vendor
copying src/pip/_vendor/six.py -> build/lib/pip/_vendor
copying src/pip/_vendor/retrying.py -> build/lib/pip/_vendor
copying src/pip/_vendor/pyparsing.py -> build/lib/pip/_vendor
copying src/pip/_vendor/ipaddress.py -> build/lib/pip/_vendor
copying src/pip/_vendor/distro.py -> build/lib/pip/_vendor
copying src/pip/_vendor/contextlib2.py -> build/lib/pip/_vendor
copying src/pip/_vendor/appdirs.py -> build/lib/pip/_vendor
copying src/pip/_vendor/__init__.py -> build/lib/pip/_vendor
creating build/lib/pip/_internal
copying src/pip/_internal/wheel_builder.py -> build/lib/pip/_internal
copying src/pip/_internal/self_outdated_check.py -> build/lib/pip/_internal
copying src/pip/_internal/pyproject.py -> build/lib/pip/_internal
copying src/pip/_internal/main.py -> build/lib/pip/_internal
copying src/pip/_internal/locations.py -> build/lib/pip/_internal
copying src/pip/_internal/exceptions.py -> build/lib/pip/_internal
copying src/pip/_internal/configuration.py -> build/lib/pip/_internal
copying src/pip/_internal/cache.py -> build/lib/pip/_internal
copying src/pip/_internal/build_env.py -> build/lib/pip/_internal
copying src/pip/_internal/__init__.py -> build/lib/pip/_internal
creating build/lib/pip/_vendor/webencodings
copying src/pip/_vendor/webencodings/x_user_defined.py -> build/lib/pip/_vendor/webencodings
copying src/pip/_vendor/webencodings/tests.py -> build/lib/pip/_vendor/webencodings
copying src/pip/_vendor/webencodings/mklabels.py -> build/lib/pip/_vendor/webencodings
copying src/pip/_vendor/webencodings/labels.py -> build/lib/pip/_vendor/webencodings
copying src/pip/_vendor/webencodings/__init__.py -> build/lib/pip/_vendor/webencodings
creating build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/response.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/request.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/poolmanager.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/filepost.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/fields.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/exceptions.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/connectionpool.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/connection.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/_version.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/_collections.py -> build/lib/pip/_vendor/urllib3
copying src/pip/_vendor/urllib3/__init__.py -> build/lib/pip/_vendor/urllib3
creating build/lib/pip/_vendor/toml
copying src/pip/_vendor/toml/tz.py -> build/lib/pip/_vendor/toml
copying src/pip/_vendor/toml/ordered.py -> build/lib/pip/_vendor/toml
copying src/pip/_vendor/toml/encoder.py -> build/lib/pip/_vendor/toml
copying src/pip/_vendor/toml/decoder.py -> build/lib/pip/_vendor/toml
copying src/pip/_vendor/toml/__init__.py -> build/lib/pip/_vendor/toml
creating build/lib/pip/_vendor/resolvelib
copying src/pip/_vendor/resolvelib/structs.py -> build/lib/pip/_vendor/resolvelib
copying src/pip/_vendor/resolvelib/resolvers.py -> build/lib/pip/_vendor/resolvelib
copying src/pip/_vendor/resolvelib/reporters.py -> build/lib/pip/_vendor/resolvelib
copying src/pip/_vendor/resolvelib/providers.py -> build/lib/pip/_vendor/resolvelib
copying src/pip/_vendor/resolvelib/__init__.py -> build/lib/pip/_vendor/resolvelib
creating build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/utils.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/structures.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/status_codes.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/sessions.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/packages.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/models.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/hooks.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/help.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/exceptions.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/cookies.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/compat.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/certs.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/auth.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/api.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/adapters.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/_internal_utils.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/__version__.py -> build/lib/pip/_vendor/requests
copying src/pip/_vendor/requests/__init__.py -> build/lib/pip/_vendor/requests
creating build/lib/pip/_vendor/progress
copying src/pip/_vendor/progress/spinner.py -> build/lib/pip/_vendor/progress
copying src/pip/_vendor/progress/counter.py -> build/lib/pip/_vendor/progress
copying src/pip/_vendor/progress/bar.py -> build/lib/pip/_vendor/progress
copying src/pip/_vendor/progress/__init__.py -> build/lib/pip/_vendor/progress
creating build/lib/pip/_vendor/pkg_resources
copying src/pip/_vendor/pkg_resources/py31compat.py -> build/lib/pip/_vendor/pkg_resources
copying src/pip/_vendor/pkg_resources/__init__.py -> build/lib/pip/_vendor/pkg_resources
creating build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/wrappers.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/meta.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/envbuild.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/dirtools.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/compat.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/colorlog.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/check.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/build.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/_in_process.py -> build/lib/pip/_vendor/pep517
copying src/pip/_vendor/pep517/__init__.py -> build/lib/pip/_vendor/pep517
creating build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/version.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/utils.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/tags.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/specifiers.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/requirements.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/markers.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/_typing.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/_structures.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/_compat.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/__init__.py -> build/lib/pip/_vendor/packaging
copying src/pip/_vendor/packaging/__about__.py -> build/lib/pip/_vendor/packaging
creating build/lib/pip/_vendor/msgpack
copying src/pip/_vendor/msgpack/fallback.py -> build/lib/pip/_vendor/msgpack
copying src/pip/_vendor/msgpack/ext.py -> build/lib/pip/_vendor/msgpack
copying src/pip/_vendor/msgpack/exceptions.py -> build/lib/pip/_vendor/msgpack
copying src/pip/_vendor/msgpack/_version.py -> build/lib/pip/_vendor/msgpack
copying src/pip/_vendor/msgpack/__init__.py -> build/lib/pip/_vendor/msgpack
creating build/lib/pip/_vendor/idna
copying src/pip/_vendor/idna/uts46data.py -> build/lib/pip/_vendor/idna
copying src/pip/_vendor/idna/package_data.py -> build/lib/pip/_vendor/idna
copying src/pip/_vendor/idna/intranges.py -> build/lib/pip/_vendor/idna
copying src/pip/_vendor/idna/idnadata.py -> build/lib/pip/_vendor/idna
copying src/pip/_vendor/idna/core.py -> build/lib/pip/_vendor/idna
copying src/pip/_vendor/idna/compat.py -> build/lib/pip/_vendor/idna
copying src/pip/_vendor/idna/codec.py -> build/lib/pip/_vendor/idna
copying src/pip/_vendor/idna/__init__.py -> build/lib/pip/_vendor/idna
creating build/lib/pip/_vendor/html5lib
copying src/pip/_vendor/html5lib/serializer.py -> build/lib/pip/_vendor/html5lib
copying src/pip/_vendor/html5lib/html5parser.py -> build/lib/pip/_vendor/html5lib
copying src/pip/_vendor/html5lib/constants.py -> build/lib/pip/_vendor/html5lib
copying src/pip/_vendor/html5lib/_utils.py -> build/lib/pip/_vendor/html5lib
copying src/pip/_vendor/html5lib/_tokenizer.py -> build/lib/pip/_vendor/html5lib
copying src/pip/_vendor/html5lib/_inputstream.py -> build/lib/pip/_vendor/html5lib
copying src/pip/_vendor/html5lib/_ihatexml.py -> build/lib/pip/_vendor/html5lib
copying src/pip/_vendor/html5lib/__init__.py -> build/lib/pip/_vendor/html5lib
creating build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/wheel.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/version.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/util.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/scripts.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/resources.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/metadata.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/markers.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/manifest.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/locators.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/index.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/database.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/compat.py -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/__init__.py -> build/lib/pip/_vendor/distlib
creating build/lib/pip/_vendor/colorama
copying src/pip/_vendor/colorama/winterm.py -> build/lib/pip/_vendor/colorama
copying src/pip/_vendor/colorama/win32.py -> build/lib/pip/_vendor/colorama
copying src/pip/_vendor/colorama/initialise.py -> build/lib/pip/_vendor/colorama
copying src/pip/_vendor/colorama/ansitowin32.py -> build/lib/pip/_vendor/colorama
copying src/pip/_vendor/colorama/ansi.py -> build/lib/pip/_vendor/colorama
copying src/pip/_vendor/colorama/__init__.py -> build/lib/pip/_vendor/colorama
creating build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/version.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/utf8prober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/universaldetector.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/sjisprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/sbcsgroupprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/sbcharsetprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/mbcssm.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/mbcsgroupprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/mbcharsetprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/latin1prober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/langturkishmodel.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/langthaimodel.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/langhungarianmodel.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/langhebrewmodel.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/langgreekmodel.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/langcyrillicmodel.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/langbulgarianmodel.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/jpcntx.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/jisfreq.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/hebrewprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/gb2312prober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/gb2312freq.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/euctwprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/euctwfreq.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/euckrprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/euckrfreq.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/eucjpprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/escsm.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/escprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/enums.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/cp949prober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/compat.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/codingstatemachine.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/charsetprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/charsetgroupprober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/chardistribution.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/big5prober.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/big5freq.py -> build/lib/pip/_vendor/chardet
copying src/pip/_vendor/chardet/__init__.py -> build/lib/pip/_vendor/chardet
creating build/lib/pip/_vendor/certifi
copying src/pip/_vendor/certifi/core.py -> build/lib/pip/_vendor/certifi
copying src/pip/_vendor/certifi/__main__.py -> build/lib/pip/_vendor/certifi
copying src/pip/_vendor/certifi/__init__.py -> build/lib/pip/_vendor/certifi
creating build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/wrapper.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/serialize.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/heuristics.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/filewrapper.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/controller.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/compat.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/cache.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/adapter.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/_cmd.py -> build/lib/pip/_vendor/cachecontrol
copying src/pip/_vendor/cachecontrol/__init__.py -> build/lib/pip/_vendor/cachecontrol
creating build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/wait.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/url.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/timeout.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/ssltransport.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/ssl_.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/retry.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/response.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/request.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/queue.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/proxy.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/connection.py -> build/lib/pip/_vendor/urllib3/util
copying src/pip/_vendor/urllib3/util/__init__.py -> build/lib/pip/_vendor/urllib3/util
creating build/lib/pip/_vendor/urllib3/packages
copying src/pip/_vendor/urllib3/packages/six.py -> build/lib/pip/_vendor/urllib3/packages
copying src/pip/_vendor/urllib3/packages/__init__.py -> build/lib/pip/_vendor/urllib3/packages
creating build/lib/pip/_vendor/urllib3/contrib
copying src/pip/_vendor/urllib3/contrib/socks.py -> build/lib/pip/_vendor/urllib3/contrib
copying src/pip/_vendor/urllib3/contrib/securetransport.py -> build/lib/pip/_vendor/urllib3/contrib
copying src/pip/_vendor/urllib3/contrib/pyopenssl.py -> build/lib/pip/_vendor/urllib3/contrib
copying src/pip/_vendor/urllib3/contrib/ntlmpool.py -> build/lib/pip/_vendor/urllib3/contrib
copying src/pip/_vendor/urllib3/contrib/appengine.py -> build/lib/pip/_vendor/urllib3/contrib
copying src/pip/_vendor/urllib3/contrib/_appengine_environ.py -> build/lib/pip/_vendor/urllib3/contrib
copying src/pip/_vendor/urllib3/contrib/__init__.py -> build/lib/pip/_vendor/urllib3/contrib
creating build/lib/pip/_vendor/urllib3/packages/ssl_match_hostname
copying src/pip/_vendor/urllib3/packages/ssl_match_hostname/_implementation.py -> build/lib/pip/_vendor/urllib3/packages/ssl_match_hostname
copying src/pip/_vendor/urllib3/packages/ssl_match_hostname/__init__.py -> build/lib/pip/_vendor/urllib3/packages/ssl_match_hostname
creating build/lib/pip/_vendor/urllib3/packages/backports
copying src/pip/_vendor/urllib3/packages/backports/makefile.py -> build/lib/pip/_vendor/urllib3/packages/backports
copying src/pip/_vendor/urllib3/packages/backports/__init__.py -> build/lib/pip/_vendor/urllib3/packages/backports
creating build/lib/pip/_vendor/urllib3/contrib/_securetransport
copying src/pip/_vendor/urllib3/contrib/_securetransport/low_level.py -> build/lib/pip/_vendor/urllib3/contrib/_securetransport
copying src/pip/_vendor/urllib3/contrib/_securetransport/bindings.py -> build/lib/pip/_vendor/urllib3/contrib/_securetransport
copying src/pip/_vendor/urllib3/contrib/_securetransport/__init__.py -> build/lib/pip/_vendor/urllib3/contrib/_securetransport
creating build/lib/pip/_vendor/resolvelib/compat
copying src/pip/_vendor/resolvelib/compat/collections_abc.py -> build/lib/pip/_vendor/resolvelib/compat
copying src/pip/_vendor/resolvelib/compat/__init__.py -> build/lib/pip/_vendor/resolvelib/compat
creating build/lib/pip/_vendor/html5lib/treewalkers
copying src/pip/_vendor/html5lib/treewalkers/genshi.py -> build/lib/pip/_vendor/html5lib/treewalkers
copying src/pip/_vendor/html5lib/treewalkers/etree_lxml.py -> build/lib/pip/_vendor/html5lib/treewalkers
copying src/pip/_vendor/html5lib/treewalkers/etree.py -> build/lib/pip/_vendor/html5lib/treewalkers
copying src/pip/_vendor/html5lib/treewalkers/dom.py -> build/lib/pip/_vendor/html5lib/treewalkers
copying src/pip/_vendor/html5lib/treewalkers/base.py -> build/lib/pip/_vendor/html5lib/treewalkers
copying src/pip/_vendor/html5lib/treewalkers/__init__.py -> build/lib/pip/_vendor/html5lib/treewalkers
creating build/lib/pip/_vendor/html5lib/treebuilders
copying src/pip/_vendor/html5lib/treebuilders/etree_lxml.py -> build/lib/pip/_vendor/html5lib/treebuilders
copying src/pip/_vendor/html5lib/treebuilders/etree.py -> build/lib/pip/_vendor/html5lib/treebuilders
copying src/pip/_vendor/html5lib/treebuilders/dom.py -> build/lib/pip/_vendor/html5lib/treebuilders
copying src/pip/_vendor/html5lib/treebuilders/base.py -> build/lib/pip/_vendor/html5lib/treebuilders
copying src/pip/_vendor/html5lib/treebuilders/__init__.py -> build/lib/pip/_vendor/html5lib/treebuilders
creating build/lib/pip/_vendor/html5lib/treeadapters
copying src/pip/_vendor/html5lib/treeadapters/sax.py -> build/lib/pip/_vendor/html5lib/treeadapters
copying src/pip/_vendor/html5lib/treeadapters/genshi.py -> build/lib/pip/_vendor/html5lib/treeadapters
copying src/pip/_vendor/html5lib/treeadapters/__init__.py -> build/lib/pip/_vendor/html5lib/treeadapters
creating build/lib/pip/_vendor/html5lib/filters
copying src/pip/_vendor/html5lib/filters/whitespace.py -> build/lib/pip/_vendor/html5lib/filters
copying src/pip/_vendor/html5lib/filters/sanitizer.py -> build/lib/pip/_vendor/html5lib/filters
copying src/pip/_vendor/html5lib/filters/optionaltags.py -> build/lib/pip/_vendor/html5lib/filters
copying src/pip/_vendor/html5lib/filters/lint.py -> build/lib/pip/_vendor/html5lib/filters
copying src/pip/_vendor/html5lib/filters/inject_meta_charset.py -> build/lib/pip/_vendor/html5lib/filters
copying src/pip/_vendor/html5lib/filters/base.py -> build/lib/pip/_vendor/html5lib/filters
copying src/pip/_vendor/html5lib/filters/alphabeticalattributes.py -> build/lib/pip/_vendor/html5lib/filters
copying src/pip/_vendor/html5lib/filters/__init__.py -> build/lib/pip/_vendor/html5lib/filters
creating build/lib/pip/_vendor/html5lib/_trie
copying src/pip/_vendor/html5lib/_trie/py.py -> build/lib/pip/_vendor/html5lib/_trie
copying src/pip/_vendor/html5lib/_trie/_base.py -> build/lib/pip/_vendor/html5lib/_trie
copying src/pip/_vendor/html5lib/_trie/__init__.py -> build/lib/pip/_vendor/html5lib/_trie
creating build/lib/pip/_vendor/distlib/_backport
copying src/pip/_vendor/distlib/_backport/tarfile.py -> build/lib/pip/_vendor/distlib/_backport
copying src/pip/_vendor/distlib/_backport/sysconfig.py -> build/lib/pip/_vendor/distlib/_backport
copying src/pip/_vendor/distlib/_backport/shutil.py -> build/lib/pip/_vendor/distlib/_backport
copying src/pip/_vendor/distlib/_backport/misc.py -> build/lib/pip/_vendor/distlib/_backport
copying src/pip/_vendor/distlib/_backport/__init__.py -> build/lib/pip/_vendor/distlib/_backport
creating build/lib/pip/_vendor/chardet/cli
copying src/pip/_vendor/chardet/cli/chardetect.py -> build/lib/pip/_vendor/chardet/cli
copying src/pip/_vendor/chardet/cli/__init__.py -> build/lib/pip/_vendor/chardet/cli
creating build/lib/pip/_vendor/cachecontrol/caches
copying src/pip/_vendor/cachecontrol/caches/redis_cache.py -> build/lib/pip/_vendor/cachecontrol/caches
copying src/pip/_vendor/cachecontrol/caches/file_cache.py -> build/lib/pip/_vendor/cachecontrol/caches
copying src/pip/_vendor/cachecontrol/caches/__init__.py -> build/lib/pip/_vendor/cachecontrol/caches
creating build/lib/pip/_internal/vcs
copying src/pip/_internal/vcs/versioncontrol.py -> build/lib/pip/_internal/vcs
copying src/pip/_internal/vcs/subversion.py -> build/lib/pip/_internal/vcs
copying src/pip/_internal/vcs/mercurial.py -> build/lib/pip/_internal/vcs
copying src/pip/_internal/vcs/git.py -> build/lib/pip/_internal/vcs
copying src/pip/_internal/vcs/bazaar.py -> build/lib/pip/_internal/vcs
copying src/pip/_internal/vcs/__init__.py -> build/lib/pip/_internal/vcs
creating build/lib/pip/_internal/utils
copying src/pip/_internal/utils/wheel.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/virtualenv.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/urls.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/unpacking.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/typing.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/temp_dir.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/subprocess.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/setuptools_build.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/pkg_resources.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/parallel.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/packaging.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/models.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/misc.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/logging.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/inject_securetransport.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/hashes.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/glibc.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/filetypes.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/filesystem.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/entrypoints.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/encoding.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/distutils_args.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/direct_url_helpers.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/deprecation.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/datetime.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/compatibility_tags.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/compat.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/appdirs.py -> build/lib/pip/_internal/utils
copying src/pip/_internal/utils/__init__.py -> build/lib/pip/_internal/utils
creating build/lib/pip/_internal/resolution
copying src/pip/_internal/resolution/base.py -> build/lib/pip/_internal/resolution
copying src/pip/_internal/resolution/__init__.py -> build/lib/pip/_internal/resolution
creating build/lib/pip/_internal/req
copying src/pip/_internal/req/req_uninstall.py -> build/lib/pip/_internal/req
copying src/pip/_internal/req/req_tracker.py -> build/lib/pip/_internal/req
copying src/pip/_internal/req/req_set.py -> build/lib/pip/_internal/req
copying src/pip/_internal/req/req_install.py -> build/lib/pip/_internal/req
copying src/pip/_internal/req/req_file.py -> build/lib/pip/_internal/req
copying src/pip/_internal/req/constructors.py -> build/lib/pip/_internal/req
copying src/pip/_internal/req/__init__.py -> build/lib/pip/_internal/req
creating build/lib/pip/_internal/operations
copying src/pip/_internal/operations/prepare.py -> build/lib/pip/_internal/operations
copying src/pip/_internal/operations/freeze.py -> build/lib/pip/_internal/operations
copying src/pip/_internal/operations/check.py -> build/lib/pip/_internal/operations
copying src/pip/_internal/operations/__init__.py -> build/lib/pip/_internal/operations
creating build/lib/pip/_internal/network
copying src/pip/_internal/network/xmlrpc.py -> build/lib/pip/_internal/network
copying src/pip/_internal/network/utils.py -> build/lib/pip/_internal/network
copying src/pip/_internal/network/session.py -> build/lib/pip/_internal/network
copying src/pip/_internal/network/lazy_wheel.py -> build/lib/pip/_internal/network
copying src/pip/_internal/network/download.py -> build/lib/pip/_internal/network
copying src/pip/_internal/network/cache.py -> build/lib/pip/_internal/network
copying src/pip/_internal/network/auth.py -> build/lib/pip/_internal/network
copying src/pip/_internal/network/__init__.py -> build/lib/pip/_internal/network
creating build/lib/pip/_internal/models
copying src/pip/_internal/models/wheel.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/target_python.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/selection_prefs.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/search_scope.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/scheme.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/link.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/index.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/format_control.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/direct_url.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/candidate.py -> build/lib/pip/_internal/models
copying src/pip/_internal/models/__init__.py -> build/lib/pip/_internal/models
creating build/lib/pip/_internal/index
copying src/pip/_internal/index/package_finder.py -> build/lib/pip/_internal/index
copying src/pip/_internal/index/collector.py -> build/lib/pip/_internal/index
copying src/pip/_internal/index/__init__.py -> build/lib/pip/_internal/index
creating build/lib/pip/_internal/distributions
copying src/pip/_internal/distributions/wheel.py -> build/lib/pip/_internal/distributions
copying src/pip/_internal/distributions/sdist.py -> build/lib/pip/_internal/distributions
copying src/pip/_internal/distributions/installed.py -> build/lib/pip/_internal/distributions
copying src/pip/_internal/distributions/base.py -> build/lib/pip/_internal/distributions
copying src/pip/_internal/distributions/__init__.py -> build/lib/pip/_internal/distributions
creating build/lib/pip/_internal/commands
copying src/pip/_internal/commands/wheel.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/uninstall.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/show.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/search.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/list.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/install.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/help.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/hash.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/freeze.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/download.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/debug.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/configuration.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/completion.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/check.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/cache.py -> build/lib/pip/_internal/commands
copying src/pip/_internal/commands/__init__.py -> build/lib/pip/_internal/commands
creating build/lib/pip/_internal/cli
copying src/pip/_internal/cli/status_codes.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/spinners.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/req_command.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/progress_bars.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/parser.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/main_parser.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/main.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/command_context.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/cmdoptions.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/base_command.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/autocompletion.py -> build/lib/pip/_internal/cli
copying src/pip/_internal/cli/__init__.py -> build/lib/pip/_internal/cli
creating build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/resolver.py -> build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/requirements.py -> build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/reporter.py -> build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/provider.py -> build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/found_candidates.py -> build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/factory.py -> build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/candidates.py -> build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/base.py -> build/lib/pip/_internal/resolution/resolvelib
copying src/pip/_internal/resolution/resolvelib/__init__.py -> build/lib/pip/_internal/resolution/resolvelib
creating build/lib/pip/_internal/resolution/legacy
copying src/pip/_internal/resolution/legacy/resolver.py -> build/lib/pip/_internal/resolution/legacy
copying src/pip/_internal/resolution/legacy/__init__.py -> build/lib/pip/_internal/resolution/legacy
creating build/lib/pip/_internal/operations/install
copying src/pip/_internal/operations/install/wheel.py -> build/lib/pip/_internal/operations/install
copying src/pip/_internal/operations/install/legacy.py -> build/lib/pip/_internal/operations/install
copying src/pip/_internal/operations/install/editable_legacy.py -> build/lib/pip/_internal/operations/install
copying src/pip/_internal/operations/install/__init__.py -> build/lib/pip/_internal/operations/install
creating build/lib/pip/_internal/operations/build
copying src/pip/_internal/operations/build/wheel_legacy.py -> build/lib/pip/_internal/operations/build
copying src/pip/_internal/operations/build/wheel.py -> build/lib/pip/_internal/operations/build
copying src/pip/_internal/operations/build/metadata_legacy.py -> build/lib/pip/_internal/operations/build
copying src/pip/_internal/operations/build/metadata.py -> build/lib/pip/_internal/operations/build
copying src/pip/_internal/operations/build/__init__.py -> build/lib/pip/_internal/operations/build
copying src/pip/_vendor/vendor.txt -> build/lib/pip/_vendor
copying src/pip/_vendor/distlib/t32.exe -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/t64.exe -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/w32.exe -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/distlib/w64.exe -> build/lib/pip/_vendor/distlib
copying src/pip/_vendor/certifi/cacert.pem -> build/lib/pip/_vendor/certifi
copying src/pip/_vendor/distlib/_backport/sysconfig.cfg -> build/lib/pip/_vendor/distlib/_backport
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/pip
creating build/bdist.linux-x86_64/wheel/pip/_internal
creating build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/autocompletion.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/base_command.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/cmdoptions.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/command_context.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/main.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/main_parser.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/parser.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/progress_bars.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/req_command.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/spinners.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
copying build/lib/pip/_internal/cli/status_codes.py -> build/bdist.linux-x86_64/wheel/pip/_internal/cli
creating build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/cache.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/check.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/completion.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/configuration.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/debug.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/download.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/freeze.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/hash.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/help.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/install.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/list.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/search.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/show.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/uninstall.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
copying build/lib/pip/_internal/commands/wheel.py -> build/bdist.linux-x86_64/wheel/pip/_internal/commands
creating build/bdist.linux-x86_64/wheel/pip/_internal/distributions
copying build/lib/pip/_internal/distributions/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/distributions
copying build/lib/pip/_internal/distributions/base.py -> build/bdist.linux-x86_64/wheel/pip/_internal/distributions
copying build/lib/pip/_internal/distributions/installed.py -> build/bdist.linux-x86_64/wheel/pip/_internal/distributions
copying build/lib/pip/_internal/distributions/sdist.py -> build/bdist.linux-x86_64/wheel/pip/_internal/distributions
copying build/lib/pip/_internal/distributions/wheel.py -> build/bdist.linux-x86_64/wheel/pip/_internal/distributions
creating build/bdist.linux-x86_64/wheel/pip/_internal/index
copying build/lib/pip/_internal/index/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/index
copying build/lib/pip/_internal/index/collector.py -> build/bdist.linux-x86_64/wheel/pip/_internal/index
copying build/lib/pip/_internal/index/package_finder.py -> build/bdist.linux-x86_64/wheel/pip/_internal/index
creating build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/candidate.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/direct_url.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/format_control.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/index.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/link.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/scheme.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/search_scope.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/selection_prefs.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/target_python.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
copying build/lib/pip/_internal/models/wheel.py -> build/bdist.linux-x86_64/wheel/pip/_internal/models
creating build/bdist.linux-x86_64/wheel/pip/_internal/network
copying build/lib/pip/_internal/network/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/network
copying build/lib/pip/_internal/network/auth.py -> build/bdist.linux-x86_64/wheel/pip/_internal/network
copying build/lib/pip/_internal/network/cache.py -> build/bdist.linux-x86_64/wheel/pip/_internal/network
copying build/lib/pip/_internal/network/download.py -> build/bdist.linux-x86_64/wheel/pip/_internal/network
copying build/lib/pip/_internal/network/lazy_wheel.py -> build/bdist.linux-x86_64/wheel/pip/_internal/network
copying build/lib/pip/_internal/network/session.py -> build/bdist.linux-x86_64/wheel/pip/_internal/network
copying build/lib/pip/_internal/network/utils.py -> build/bdist.linux-x86_64/wheel/pip/_internal/network
copying build/lib/pip/_internal/network/xmlrpc.py -> build/bdist.linux-x86_64/wheel/pip/_internal/network
creating build/bdist.linux-x86_64/wheel/pip/_internal/operations
creating build/bdist.linux-x86_64/wheel/pip/_internal/operations/build
copying build/lib/pip/_internal/operations/build/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/build
copying build/lib/pip/_internal/operations/build/metadata.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/build
copying build/lib/pip/_internal/operations/build/metadata_legacy.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/build
copying build/lib/pip/_internal/operations/build/wheel.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/build
copying build/lib/pip/_internal/operations/build/wheel_legacy.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/build
creating build/bdist.linux-x86_64/wheel/pip/_internal/operations/install
copying build/lib/pip/_internal/operations/install/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/install
copying build/lib/pip/_internal/operations/install/editable_legacy.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/install
copying build/lib/pip/_internal/operations/install/legacy.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/install
copying build/lib/pip/_internal/operations/install/wheel.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations/install
copying build/lib/pip/_internal/operations/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations
copying build/lib/pip/_internal/operations/check.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations
copying build/lib/pip/_internal/operations/freeze.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations
copying build/lib/pip/_internal/operations/prepare.py -> build/bdist.linux-x86_64/wheel/pip/_internal/operations
creating build/bdist.linux-x86_64/wheel/pip/_internal/req
copying build/lib/pip/_internal/req/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/req
copying build/lib/pip/_internal/req/constructors.py -> build/bdist.linux-x86_64/wheel/pip/_internal/req
copying build/lib/pip/_internal/req/req_file.py -> build/bdist.linux-x86_64/wheel/pip/_internal/req
copying build/lib/pip/_internal/req/req_install.py -> build/bdist.linux-x86_64/wheel/pip/_internal/req
copying build/lib/pip/_internal/req/req_set.py -> build/bdist.linux-x86_64/wheel/pip/_internal/req
copying build/lib/pip/_internal/req/req_tracker.py -> build/bdist.linux-x86_64/wheel/pip/_internal/req
copying build/lib/pip/_internal/req/req_uninstall.py -> build/bdist.linux-x86_64/wheel/pip/_internal/req
creating build/bdist.linux-x86_64/wheel/pip/_internal/resolution
creating build/bdist.linux-x86_64/wheel/pip/_internal/resolution/legacy
copying build/lib/pip/_internal/resolution/legacy/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/legacy
copying build/lib/pip/_internal/resolution/legacy/resolver.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/legacy
creating build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/base.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/candidates.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/factory.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/found_candidates.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/provider.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/reporter.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/requirements.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/resolvelib/resolver.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution/resolvelib
copying build/lib/pip/_internal/resolution/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution
copying build/lib/pip/_internal/resolution/base.py -> build/bdist.linux-x86_64/wheel/pip/_internal/resolution
creating build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/appdirs.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/compat.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/compatibility_tags.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/datetime.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/deprecation.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/direct_url_helpers.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/distutils_args.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/encoding.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/entrypoints.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/filesystem.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/filetypes.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/glibc.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/hashes.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/inject_securetransport.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/logging.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/misc.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/models.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/packaging.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/parallel.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/pkg_resources.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/setuptools_build.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/subprocess.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/temp_dir.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/typing.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/unpacking.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/urls.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/virtualenv.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
copying build/lib/pip/_internal/utils/wheel.py -> build/bdist.linux-x86_64/wheel/pip/_internal/utils
creating build/bdist.linux-x86_64/wheel/pip/_internal/vcs
copying build/lib/pip/_internal/vcs/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal/vcs
copying build/lib/pip/_internal/vcs/bazaar.py -> build/bdist.linux-x86_64/wheel/pip/_internal/vcs
copying build/lib/pip/_internal/vcs/git.py -> build/bdist.linux-x86_64/wheel/pip/_internal/vcs
copying build/lib/pip/_internal/vcs/mercurial.py -> build/bdist.linux-x86_64/wheel/pip/_internal/vcs
copying build/lib/pip/_internal/vcs/subversion.py -> build/bdist.linux-x86_64/wheel/pip/_internal/vcs
copying build/lib/pip/_internal/vcs/versioncontrol.py -> build/bdist.linux-x86_64/wheel/pip/_internal/vcs
copying build/lib/pip/_internal/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/build_env.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/cache.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/configuration.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/exceptions.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/locations.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/main.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/pyproject.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/self_outdated_check.py -> build/bdist.linux-x86_64/wheel/pip/_internal
copying build/lib/pip/_internal/wheel_builder.py -> build/bdist.linux-x86_64/wheel/pip/_internal
creating build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/_vendor/vendor.txt -> build/bdist.linux-x86_64/wheel/pip/_vendor
creating build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
creating build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol/caches
copying build/lib/pip/_vendor/cachecontrol/caches/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol/caches
copying build/lib/pip/_vendor/cachecontrol/caches/file_cache.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol/caches
copying build/lib/pip/_vendor/cachecontrol/caches/redis_cache.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol/caches
copying build/lib/pip/_vendor/cachecontrol/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/_cmd.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/adapter.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/cache.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/compat.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/controller.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/filewrapper.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/heuristics.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/serialize.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
copying build/lib/pip/_vendor/cachecontrol/wrapper.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/cachecontrol
creating build/bdist.linux-x86_64/wheel/pip/_vendor/certifi
copying build/lib/pip/_vendor/certifi/cacert.pem -> build/bdist.linux-x86_64/wheel/pip/_vendor/certifi
copying build/lib/pip/_vendor/certifi/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/certifi
copying build/lib/pip/_vendor/certifi/__main__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/certifi
copying build/lib/pip/_vendor/certifi/core.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/certifi
creating build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
creating build/bdist.linux-x86_64/wheel/pip/_vendor/chardet/cli
copying build/lib/pip/_vendor/chardet/cli/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet/cli
copying build/lib/pip/_vendor/chardet/cli/chardetect.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet/cli
copying build/lib/pip/_vendor/chardet/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/big5freq.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/big5prober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/chardistribution.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/charsetgroupprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/charsetprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/codingstatemachine.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/compat.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/cp949prober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/enums.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/escprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/escsm.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/eucjpprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/euckrfreq.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/euckrprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/euctwfreq.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/euctwprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/gb2312freq.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/gb2312prober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/hebrewprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/jisfreq.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/jpcntx.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/langbulgarianmodel.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/langcyrillicmodel.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/langgreekmodel.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/langhebrewmodel.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/langhungarianmodel.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/langthaimodel.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/langturkishmodel.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/latin1prober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/mbcharsetprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/mbcsgroupprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/mbcssm.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/sbcharsetprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/sbcsgroupprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/sjisprober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/universaldetector.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/utf8prober.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
copying build/lib/pip/_vendor/chardet/version.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/chardet
creating build/bdist.linux-x86_64/wheel/pip/_vendor/colorama
copying build/lib/pip/_vendor/colorama/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/colorama
copying build/lib/pip/_vendor/colorama/ansi.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/colorama
copying build/lib/pip/_vendor/colorama/ansitowin32.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/colorama
copying build/lib/pip/_vendor/colorama/initialise.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/colorama
copying build/lib/pip/_vendor/colorama/win32.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/colorama
copying build/lib/pip/_vendor/colorama/winterm.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/colorama
creating build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/w64.exe -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/w32.exe -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/t64.exe -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/t32.exe -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
creating build/bdist.linux-x86_64/wheel/pip/_vendor/distlib/_backport
copying build/lib/pip/_vendor/distlib/_backport/sysconfig.cfg -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib/_backport
copying build/lib/pip/_vendor/distlib/_backport/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib/_backport
copying build/lib/pip/_vendor/distlib/_backport/misc.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib/_backport
copying build/lib/pip/_vendor/distlib/_backport/shutil.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib/_backport
copying build/lib/pip/_vendor/distlib/_backport/sysconfig.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib/_backport
copying build/lib/pip/_vendor/distlib/_backport/tarfile.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib/_backport
copying build/lib/pip/_vendor/distlib/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/compat.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/database.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/index.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/locators.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/manifest.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/markers.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/metadata.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/resources.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/scripts.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/util.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/version.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
copying build/lib/pip/_vendor/distlib/wheel.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/distlib
creating build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
creating build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/_trie
copying build/lib/pip/_vendor/html5lib/_trie/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/_trie
copying build/lib/pip/_vendor/html5lib/_trie/_base.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/_trie
copying build/lib/pip/_vendor/html5lib/_trie/py.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/_trie
creating build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
copying build/lib/pip/_vendor/html5lib/filters/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
copying build/lib/pip/_vendor/html5lib/filters/alphabeticalattributes.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
copying build/lib/pip/_vendor/html5lib/filters/base.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
copying build/lib/pip/_vendor/html5lib/filters/inject_meta_charset.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
copying build/lib/pip/_vendor/html5lib/filters/lint.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
copying build/lib/pip/_vendor/html5lib/filters/optionaltags.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
copying build/lib/pip/_vendor/html5lib/filters/sanitizer.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
copying build/lib/pip/_vendor/html5lib/filters/whitespace.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/filters
creating build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treeadapters
copying build/lib/pip/_vendor/html5lib/treeadapters/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treeadapters
copying build/lib/pip/_vendor/html5lib/treeadapters/genshi.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treeadapters
copying build/lib/pip/_vendor/html5lib/treeadapters/sax.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treeadapters
creating build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treebuilders
copying build/lib/pip/_vendor/html5lib/treebuilders/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treebuilders
copying build/lib/pip/_vendor/html5lib/treebuilders/base.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treebuilders
copying build/lib/pip/_vendor/html5lib/treebuilders/dom.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treebuilders
copying build/lib/pip/_vendor/html5lib/treebuilders/etree.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treebuilders
copying build/lib/pip/_vendor/html5lib/treebuilders/etree_lxml.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treebuilders
creating build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treewalkers
copying build/lib/pip/_vendor/html5lib/treewalkers/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treewalkers
copying build/lib/pip/_vendor/html5lib/treewalkers/base.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treewalkers
copying build/lib/pip/_vendor/html5lib/treewalkers/dom.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treewalkers
copying build/lib/pip/_vendor/html5lib/treewalkers/etree.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treewalkers
copying build/lib/pip/_vendor/html5lib/treewalkers/etree_lxml.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treewalkers
copying build/lib/pip/_vendor/html5lib/treewalkers/genshi.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib/treewalkers
copying build/lib/pip/_vendor/html5lib/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
copying build/lib/pip/_vendor/html5lib/_ihatexml.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
copying build/lib/pip/_vendor/html5lib/_inputstream.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
copying build/lib/pip/_vendor/html5lib/_tokenizer.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
copying build/lib/pip/_vendor/html5lib/_utils.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
copying build/lib/pip/_vendor/html5lib/constants.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
copying build/lib/pip/_vendor/html5lib/html5parser.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
copying build/lib/pip/_vendor/html5lib/serializer.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/html5lib
creating build/bdist.linux-x86_64/wheel/pip/_vendor/idna
copying build/lib/pip/_vendor/idna/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/idna
copying build/lib/pip/_vendor/idna/codec.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/idna
copying build/lib/pip/_vendor/idna/compat.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/idna
copying build/lib/pip/_vendor/idna/core.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/idna
copying build/lib/pip/_vendor/idna/idnadata.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/idna
copying build/lib/pip/_vendor/idna/intranges.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/idna
copying build/lib/pip/_vendor/idna/package_data.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/idna
copying build/lib/pip/_vendor/idna/uts46data.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/idna
creating build/bdist.linux-x86_64/wheel/pip/_vendor/msgpack
copying build/lib/pip/_vendor/msgpack/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/msgpack
copying build/lib/pip/_vendor/msgpack/_version.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/msgpack
copying build/lib/pip/_vendor/msgpack/exceptions.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/msgpack
copying build/lib/pip/_vendor/msgpack/ext.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/msgpack
copying build/lib/pip/_vendor/msgpack/fallback.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/msgpack
creating build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/__about__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/_compat.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/_structures.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/_typing.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/markers.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/requirements.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/specifiers.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/tags.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/utils.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
copying build/lib/pip/_vendor/packaging/version.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/packaging
creating build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/_in_process.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/build.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/check.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/colorlog.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/compat.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/dirtools.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/envbuild.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/meta.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
copying build/lib/pip/_vendor/pep517/wrappers.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pep517
creating build/bdist.linux-x86_64/wheel/pip/_vendor/pkg_resources
copying build/lib/pip/_vendor/pkg_resources/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pkg_resources
copying build/lib/pip/_vendor/pkg_resources/py31compat.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/pkg_resources
creating build/bdist.linux-x86_64/wheel/pip/_vendor/progress
copying build/lib/pip/_vendor/progress/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/progress
copying build/lib/pip/_vendor/progress/bar.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/progress
copying build/lib/pip/_vendor/progress/counter.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/progress
copying build/lib/pip/_vendor/progress/spinner.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/progress
creating build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/__version__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/_internal_utils.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/adapters.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/api.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/auth.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/certs.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/compat.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/cookies.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/exceptions.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/help.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/hooks.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/models.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/packages.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/sessions.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/status_codes.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/structures.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
copying build/lib/pip/_vendor/requests/utils.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/requests
creating build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib
creating build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib/compat
copying build/lib/pip/_vendor/resolvelib/compat/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib/compat
copying build/lib/pip/_vendor/resolvelib/compat/collections_abc.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib/compat
copying build/lib/pip/_vendor/resolvelib/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib
copying build/lib/pip/_vendor/resolvelib/providers.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib
copying build/lib/pip/_vendor/resolvelib/reporters.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib
copying build/lib/pip/_vendor/resolvelib/resolvers.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib
copying build/lib/pip/_vendor/resolvelib/structs.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/resolvelib
creating build/bdist.linux-x86_64/wheel/pip/_vendor/toml
copying build/lib/pip/_vendor/toml/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/toml
copying build/lib/pip/_vendor/toml/decoder.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/toml
copying build/lib/pip/_vendor/toml/encoder.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/toml
copying build/lib/pip/_vendor/toml/ordered.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/toml
copying build/lib/pip/_vendor/toml/tz.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/toml
creating build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
creating build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib
creating build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib/_securetransport
copying build/lib/pip/_vendor/urllib3/contrib/_securetransport/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib/_securetransport
copying build/lib/pip/_vendor/urllib3/contrib/_securetransport/bindings.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib/_securetransport
copying build/lib/pip/_vendor/urllib3/contrib/_securetransport/low_level.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib/_securetransport
copying build/lib/pip/_vendor/urllib3/contrib/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib
copying build/lib/pip/_vendor/urllib3/contrib/_appengine_environ.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib
copying build/lib/pip/_vendor/urllib3/contrib/appengine.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib
copying build/lib/pip/_vendor/urllib3/contrib/ntlmpool.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib
copying build/lib/pip/_vendor/urllib3/contrib/pyopenssl.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib
copying build/lib/pip/_vendor/urllib3/contrib/securetransport.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib
copying build/lib/pip/_vendor/urllib3/contrib/socks.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/contrib
creating build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages
creating build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages/backports
copying build/lib/pip/_vendor/urllib3/packages/backports/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages/backports
copying build/lib/pip/_vendor/urllib3/packages/backports/makefile.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages/backports
creating build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages/ssl_match_hostname
copying build/lib/pip/_vendor/urllib3/packages/ssl_match_hostname/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages/ssl_match_hostname
copying build/lib/pip/_vendor/urllib3/packages/ssl_match_hostname/_implementation.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages/ssl_match_hostname
copying build/lib/pip/_vendor/urllib3/packages/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages
copying build/lib/pip/_vendor/urllib3/packages/six.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/packages
creating build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/connection.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/proxy.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/queue.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/request.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/response.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/retry.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/ssl_.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/ssltransport.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/timeout.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/url.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/util/wait.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3/util
copying build/lib/pip/_vendor/urllib3/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/_collections.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/_version.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/connection.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/connectionpool.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/exceptions.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/fields.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/filepost.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/poolmanager.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/request.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
copying build/lib/pip/_vendor/urllib3/response.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/urllib3
creating build/bdist.linux-x86_64/wheel/pip/_vendor/webencodings
copying build/lib/pip/_vendor/webencodings/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/webencodings
copying build/lib/pip/_vendor/webencodings/labels.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/webencodings
copying build/lib/pip/_vendor/webencodings/mklabels.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/webencodings
copying build/lib/pip/_vendor/webencodings/tests.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/webencodings
copying build/lib/pip/_vendor/webencodings/x_user_defined.py -> build/bdist.linux-x86_64/wheel/pip/_vendor/webencodings
copying build/lib/pip/_vendor/__init__.py -> build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/_vendor/appdirs.py -> build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/_vendor/contextlib2.py -> build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/_vendor/distro.py -> build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/_vendor/ipaddress.py -> build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/_vendor/pyparsing.py -> build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/_vendor/retrying.py -> build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/_vendor/six.py -> build/bdist.linux-x86_64/wheel/pip/_vendor
copying build/lib/pip/__init__.py -> build/bdist.linux-x86_64/wheel/pip
copying build/lib/pip/__main__.py -> build/bdist.linux-x86_64/wheel/pip
running install_egg_info
running egg_info
creating src/pip.egg-info
writing src/pip.egg-info/PKG-INFO
writing top-level names to src/pip.egg-info/top_level.txt
writing dependency_links to src/pip.egg-info/dependency_links.txt
writing entry points to src/pip.egg-info/entry_points.txt
writing manifest file 'src/pip.egg-info/SOURCES.txt'
reading manifest file 'src/pip.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'docs/docutils.conf'
warning: no previously-included files found matching '.coveragerc'
warning: no previously-included files found matching '.mailmap'
warning: no previously-included files found matching '.appveyor.yml'
warning: no previously-included files found matching '.travis.yml'
warning: no previously-included files found matching '.readthedocs.yml'
warning: no previously-included files found matching '.pre-commit-config.yaml'
warning: no previously-included files found matching 'tox.ini'
warning: no previously-included files found matching 'noxfile.py'
warning: no files found matching '*.css' under directory 'docs'
warning: no previously-included files found matching 'src/pip/_vendor/six'
warning: no previously-included files found matching 'src/pip/_vendor/six/moves'
warning: no previously-included files matching '*.pyi' found under directory 'src/pip/_vendor'
no previously-included directories found matching '.github'
no previously-included directories found matching '.azure-pipelines'
no previously-included directories found matching 'docs/build'
no previously-included directories found matching 'news'
no previously-included directories found matching 'tasks'
no previously-included directories found matching 'tests'
no previously-included directories found matching 'tools'
writing manifest file 'src/pip.egg-info/SOURCES.txt'
Copying src/pip.egg-info to build/bdist.linux-x86_64/wheel/pip-20.3.4-py2.7.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pip-20.3.4.dist-info/WHEEL
creating 'dist/pip-20.3.4-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pip/__init__.py'
adding 'pip/__main__.py'
adding 'pip/_internal/__init__.py'
adding 'pip/_internal/build_env.py'
adding 'pip/_internal/cache.py'
adding 'pip/_internal/configuration.py'
adding 'pip/_internal/exceptions.py'
adding 'pip/_internal/locations.py'
adding 'pip/_internal/main.py'
adding 'pip/_internal/pyproject.py'
adding 'pip/_internal/self_outdated_check.py'
adding 'pip/_internal/wheel_builder.py'
adding 'pip/_internal/cli/__init__.py'
adding 'pip/_internal/cli/autocompletion.py'
adding 'pip/_internal/cli/base_command.py'
adding 'pip/_internal/cli/cmdoptions.py'
adding 'pip/_internal/cli/command_context.py'
adding 'pip/_internal/cli/main.py'
adding 'pip/_internal/cli/main_parser.py'
adding 'pip/_internal/cli/parser.py'
adding 'pip/_internal/cli/progress_bars.py'
adding 'pip/_internal/cli/req_command.py'
adding 'pip/_internal/cli/spinners.py'
adding 'pip/_internal/cli/status_codes.py'
adding 'pip/_internal/commands/__init__.py'
adding 'pip/_internal/commands/cache.py'
adding 'pip/_internal/commands/check.py'
adding 'pip/_internal/commands/completion.py'
adding 'pip/_internal/commands/configuration.py'
adding 'pip/_internal/commands/debug.py'
adding 'pip/_internal/commands/download.py'
adding 'pip/_internal/commands/freeze.py'
adding 'pip/_internal/commands/hash.py'
adding 'pip/_internal/commands/help.py'
adding 'pip/_internal/commands/install.py'
adding 'pip/_internal/commands/list.py'
adding 'pip/_internal/commands/search.py'
adding 'pip/_internal/commands/show.py'
adding 'pip/_internal/commands/uninstall.py'
adding 'pip/_internal/commands/wheel.py'
adding 'pip/_internal/distributions/__init__.py'
adding 'pip/_internal/distributions/base.py'
adding 'pip/_internal/distributions/installed.py'
adding 'pip/_internal/distributions/sdist.py'
adding 'pip/_internal/distributions/wheel.py'
adding 'pip/_internal/index/__init__.py'
adding 'pip/_internal/index/collector.py'
adding 'pip/_internal/index/package_finder.py'
adding 'pip/_internal/models/__init__.py'
adding 'pip/_internal/models/candidate.py'
adding 'pip/_internal/models/direct_url.py'
adding 'pip/_internal/models/format_control.py'
adding 'pip/_internal/models/index.py'
adding 'pip/_internal/models/link.py'
adding 'pip/_internal/models/scheme.py'
adding 'pip/_internal/models/search_scope.py'
adding 'pip/_internal/models/selection_prefs.py'
adding 'pip/_internal/models/target_python.py'
adding 'pip/_internal/models/wheel.py'
adding 'pip/_internal/network/__init__.py'
adding 'pip/_internal/network/auth.py'
adding 'pip/_internal/network/cache.py'
adding 'pip/_internal/network/download.py'
adding 'pip/_internal/network/lazy_wheel.py'
adding 'pip/_internal/network/session.py'
adding 'pip/_internal/network/utils.py'
adding 'pip/_internal/network/xmlrpc.py'
adding 'pip/_internal/operations/__init__.py'
adding 'pip/_internal/operations/check.py'
adding 'pip/_internal/operations/freeze.py'
adding 'pip/_internal/operations/prepare.py'
adding 'pip/_internal/operations/build/__init__.py'
adding 'pip/_internal/operations/build/metadata.py'
adding 'pip/_internal/operations/build/metadata_legacy.py'
adding 'pip/_internal/operations/build/wheel.py'
adding 'pip/_internal/operations/build/wheel_legacy.py'
adding 'pip/_internal/operations/install/__init__.py'
adding 'pip/_internal/operations/install/editable_legacy.py'
adding 'pip/_internal/operations/install/legacy.py'
adding 'pip/_internal/operations/install/wheel.py'
adding 'pip/_internal/req/__init__.py'
adding 'pip/_internal/req/constructors.py'
adding 'pip/_internal/req/req_file.py'
adding 'pip/_internal/req/req_install.py'
adding 'pip/_internal/req/req_set.py'
adding 'pip/_internal/req/req_tracker.py'
adding 'pip/_internal/req/req_uninstall.py'
adding 'pip/_internal/resolution/__init__.py'
adding 'pip/_internal/resolution/base.py'
adding 'pip/_internal/resolution/legacy/__init__.py'
adding 'pip/_internal/resolution/legacy/resolver.py'
adding 'pip/_internal/resolution/resolvelib/__init__.py'
adding 'pip/_internal/resolution/resolvelib/base.py'
adding 'pip/_internal/resolution/resolvelib/candidates.py'
adding 'pip/_internal/resolution/resolvelib/factory.py'
adding 'pip/_internal/resolution/resolvelib/found_candidates.py'
adding 'pip/_internal/resolution/resolvelib/provider.py'
adding 'pip/_internal/resolution/resolvelib/reporter.py'
adding 'pip/_internal/resolution/resolvelib/requirements.py'
adding 'pip/_internal/resolution/resolvelib/resolver.py'
adding 'pip/_internal/utils/__init__.py'
adding 'pip/_internal/utils/appdirs.py'
adding 'pip/_internal/utils/compat.py'
adding 'pip/_internal/utils/compatibility_tags.py'
adding 'pip/_internal/utils/datetime.py'
adding 'pip/_internal/utils/deprecation.py'
adding 'pip/_internal/utils/direct_url_helpers.py'
adding 'pip/_internal/utils/distutils_args.py'
adding 'pip/_internal/utils/encoding.py'
adding 'pip/_internal/utils/entrypoints.py'
adding 'pip/_internal/utils/filesystem.py'
adding 'pip/_internal/utils/filetypes.py'
adding 'pip/_internal/utils/glibc.py'
adding 'pip/_internal/utils/hashes.py'
adding 'pip/_internal/utils/inject_securetransport.py'
adding 'pip/_internal/utils/logging.py'
adding 'pip/_internal/utils/misc.py'
adding 'pip/_internal/utils/models.py'
adding 'pip/_internal/utils/packaging.py'
adding 'pip/_internal/utils/parallel.py'
adding 'pip/_internal/utils/pkg_resources.py'
adding 'pip/_internal/utils/setuptools_build.py'
adding 'pip/_internal/utils/subprocess.py'
adding 'pip/_internal/utils/temp_dir.py'
adding 'pip/_internal/utils/typing.py'
adding 'pip/_internal/utils/unpacking.py'
adding 'pip/_internal/utils/urls.py'
adding 'pip/_internal/utils/virtualenv.py'
adding 'pip/_internal/utils/wheel.py'
adding 'pip/_internal/vcs/__init__.py'
adding 'pip/_internal/vcs/bazaar.py'
adding 'pip/_internal/vcs/git.py'
adding 'pip/_internal/vcs/mercurial.py'
adding 'pip/_internal/vcs/subversion.py'
adding 'pip/_internal/vcs/versioncontrol.py'
adding 'pip/_vendor/__init__.py'
adding 'pip/_vendor/appdirs.py'
adding 'pip/_vendor/contextlib2.py'
adding 'pip/_vendor/distro.py'
adding 'pip/_vendor/ipaddress.py'
adding 'pip/_vendor/pyparsing.py'
adding 'pip/_vendor/retrying.py'
adding 'pip/_vendor/six.py'
adding 'pip/_vendor/vendor.txt'
adding 'pip/_vendor/cachecontrol/__init__.py'
adding 'pip/_vendor/cachecontrol/_cmd.py'
adding 'pip/_vendor/cachecontrol/adapter.py'
adding 'pip/_vendor/cachecontrol/cache.py'
adding 'pip/_vendor/cachecontrol/compat.py'
adding 'pip/_vendor/cachecontrol/controller.py'
adding 'pip/_vendor/cachecontrol/filewrapper.py'
adding 'pip/_vendor/cachecontrol/heuristics.py'
adding 'pip/_vendor/cachecontrol/serialize.py'
adding 'pip/_vendor/cachecontrol/wrapper.py'
adding 'pip/_vendor/cachecontrol/caches/__init__.py'
adding 'pip/_vendor/cachecontrol/caches/file_cache.py'
adding 'pip/_vendor/cachecontrol/caches/redis_cache.py'
adding 'pip/_vendor/certifi/__init__.py'
adding 'pip/_vendor/certifi/__main__.py'
adding 'pip/_vendor/certifi/cacert.pem'
adding 'pip/_vendor/certifi/core.py'
adding 'pip/_vendor/chardet/__init__.py'
adding 'pip/_vendor/chardet/big5freq.py'
adding 'pip/_vendor/chardet/big5prober.py'
adding 'pip/_vendor/chardet/chardistribution.py'
adding 'pip/_vendor/chardet/charsetgroupprober.py'
adding 'pip/_vendor/chardet/charsetprober.py'
adding 'pip/_vendor/chardet/codingstatemachine.py'
adding 'pip/_vendor/chardet/compat.py'
adding 'pip/_vendor/chardet/cp949prober.py'
adding 'pip/_vendor/chardet/enums.py'
adding 'pip/_vendor/chardet/escprober.py'
adding 'pip/_vendor/chardet/escsm.py'
adding 'pip/_vendor/chardet/eucjpprober.py'
adding 'pip/_vendor/chardet/euckrfreq.py'
adding 'pip/_vendor/chardet/euckrprober.py'
adding 'pip/_vendor/chardet/euctwfreq.py'
adding 'pip/_vendor/chardet/euctwprober.py'
adding 'pip/_vendor/chardet/gb2312freq.py'
adding 'pip/_vendor/chardet/gb2312prober.py'
adding 'pip/_vendor/chardet/hebrewprober.py'
adding 'pip/_vendor/chardet/jisfreq.py'
adding 'pip/_vendor/chardet/jpcntx.py'
adding 'pip/_vendor/chardet/langbulgarianmodel.py'
adding 'pip/_vendor/chardet/langcyrillicmodel.py'
adding 'pip/_vendor/chardet/langgreekmodel.py'
adding 'pip/_vendor/chardet/langhebrewmodel.py'
adding 'pip/_vendor/chardet/langhungarianmodel.py'
adding 'pip/_vendor/chardet/langthaimodel.py'
adding 'pip/_vendor/chardet/langturkishmodel.py'
adding 'pip/_vendor/chardet/latin1prober.py'
adding 'pip/_vendor/chardet/mbcharsetprober.py'
adding 'pip/_vendor/chardet/mbcsgroupprober.py'
adding 'pip/_vendor/chardet/mbcssm.py'
adding 'pip/_vendor/chardet/sbcharsetprober.py'
adding 'pip/_vendor/chardet/sbcsgroupprober.py'
adding 'pip/_vendor/chardet/sjisprober.py'
adding 'pip/_vendor/chardet/universaldetector.py'
adding 'pip/_vendor/chardet/utf8prober.py'
adding 'pip/_vendor/chardet/version.py'
adding 'pip/_vendor/chardet/cli/__init__.py'
adding 'pip/_vendor/chardet/cli/chardetect.py'
adding 'pip/_vendor/colorama/__init__.py'
adding 'pip/_vendor/colorama/ansi.py'
adding 'pip/_vendor/colorama/ansitowin32.py'
adding 'pip/_vendor/colorama/initialise.py'
adding 'pip/_vendor/colorama/win32.py'
adding 'pip/_vendor/colorama/winterm.py'
adding 'pip/_vendor/distlib/__init__.py'
adding 'pip/_vendor/distlib/compat.py'
adding 'pip/_vendor/distlib/database.py'
adding 'pip/_vendor/distlib/index.py'
adding 'pip/_vendor/distlib/locators.py'
adding 'pip/_vendor/distlib/manifest.py'
adding 'pip/_vendor/distlib/markers.py'
adding 'pip/_vendor/distlib/metadata.py'
adding 'pip/_vendor/distlib/resources.py'
adding 'pip/_vendor/distlib/scripts.py'
adding 'pip/_vendor/distlib/t32.exe'
adding 'pip/_vendor/distlib/t64.exe'
adding 'pip/_vendor/distlib/util.py'
adding 'pip/_vendor/distlib/version.py'
adding 'pip/_vendor/distlib/w32.exe'
adding 'pip/_vendor/distlib/w64.exe'
adding 'pip/_vendor/distlib/wheel.py'
adding 'pip/_vendor/distlib/_backport/__init__.py'
adding 'pip/_vendor/distlib/_backport/misc.py'
adding 'pip/_vendor/distlib/_backport/shutil.py'
adding 'pip/_vendor/distlib/_backport/sysconfig.cfg'
adding 'pip/_vendor/distlib/_backport/sysconfig.py'
adding 'pip/_vendor/distlib/_backport/tarfile.py'
adding 'pip/_vendor/html5lib/__init__.py'
adding 'pip/_vendor/html5lib/_ihatexml.py'
adding 'pip/_vendor/html5lib/_inputstream.py'
adding 'pip/_vendor/html5lib/_tokenizer.py'
adding 'pip/_vendor/html5lib/_utils.py'
adding 'pip/_vendor/html5lib/constants.py'
adding 'pip/_vendor/html5lib/html5parser.py'
adding 'pip/_vendor/html5lib/serializer.py'
adding 'pip/_vendor/html5lib/_trie/__init__.py'
adding 'pip/_vendor/html5lib/_trie/_base.py'
adding 'pip/_vendor/html5lib/_trie/py.py'
adding 'pip/_vendor/html5lib/filters/__init__.py'
adding 'pip/_vendor/html5lib/filters/alphabeticalattributes.py'
adding 'pip/_vendor/html5lib/filters/base.py'
adding 'pip/_vendor/html5lib/filters/inject_meta_charset.py'
adding 'pip/_vendor/html5lib/filters/lint.py'
adding 'pip/_vendor/html5lib/filters/optionaltags.py'
adding 'pip/_vendor/html5lib/filters/sanitizer.py'
adding 'pip/_vendor/html5lib/filters/whitespace.py'
adding 'pip/_vendor/html5lib/treeadapters/__init__.py'
adding 'pip/_vendor/html5lib/treeadapters/genshi.py'
adding 'pip/_vendor/html5lib/treeadapters/sax.py'
adding 'pip/_vendor/html5lib/treebuilders/__init__.py'
adding 'pip/_vendor/html5lib/treebuilders/base.py'
adding 'pip/_vendor/html5lib/treebuilders/dom.py'
adding 'pip/_vendor/html5lib/treebuilders/etree.py'
adding 'pip/_vendor/html5lib/treebuilders/etree_lxml.py'
adding 'pip/_vendor/html5lib/treewalkers/__init__.py'
adding 'pip/_vendor/html5lib/treewalkers/base.py'
adding 'pip/_vendor/html5lib/treewalkers/dom.py'
adding 'pip/_vendor/html5lib/treewalkers/etree.py'
adding 'pip/_vendor/html5lib/treewalkers/etree_lxml.py'
adding 'pip/_vendor/html5lib/treewalkers/genshi.py'
adding 'pip/_vendor/idna/__init__.py'
adding 'pip/_vendor/idna/codec.py'
adding 'pip/_vendor/idna/compat.py'
adding 'pip/_vendor/idna/core.py'
adding 'pip/_vendor/idna/idnadata.py'
adding 'pip/_vendor/idna/intranges.py'
adding 'pip/_vendor/idna/package_data.py'
adding 'pip/_vendor/idna/uts46data.py'
adding 'pip/_vendor/msgpack/__init__.py'
adding 'pip/_vendor/msgpack/_version.py'
adding 'pip/_vendor/msgpack/exceptions.py'
adding 'pip/_vendor/msgpack/ext.py'
adding 'pip/_vendor/msgpack/fallback.py'
adding 'pip/_vendor/packaging/__about__.py'
adding 'pip/_vendor/packaging/__init__.py'
adding 'pip/_vendor/packaging/_compat.py'
adding 'pip/_vendor/packaging/_structures.py'
adding 'pip/_vendor/packaging/_typing.py'
adding 'pip/_vendor/packaging/markers.py'
adding 'pip/_vendor/packaging/requirements.py'
adding 'pip/_vendor/packaging/specifiers.py'
adding 'pip/_vendor/packaging/tags.py'
adding 'pip/_vendor/packaging/utils.py'
adding 'pip/_vendor/packaging/version.py'
adding 'pip/_vendor/pep517/__init__.py'
adding 'pip/_vendor/pep517/_in_process.py'
adding 'pip/_vendor/pep517/build.py'
adding 'pip/_vendor/pep517/check.py'
adding 'pip/_vendor/pep517/colorlog.py'
adding 'pip/_vendor/pep517/compat.py'
adding 'pip/_vendor/pep517/dirtools.py'
adding 'pip/_vendor/pep517/envbuild.py'
adding 'pip/_vendor/pep517/meta.py'
adding 'pip/_vendor/pep517/wrappers.py'
adding 'pip/_vendor/pkg_resources/__init__.py'
adding 'pip/_vendor/pkg_resources/py31compat.py'
adding 'pip/_vendor/progress/__init__.py'
adding 'pip/_vendor/progress/bar.py'
adding 'pip/_vendor/progress/counter.py'
adding 'pip/_vendor/progress/spinner.py'
adding 'pip/_vendor/requests/__init__.py'
adding 'pip/_vendor/requests/__version__.py'
adding 'pip/_vendor/requests/_internal_utils.py'
adding 'pip/_vendor/requests/adapters.py'
adding 'pip/_vendor/requests/api.py'
adding 'pip/_vendor/requests/auth.py'
adding 'pip/_vendor/requests/certs.py'
adding 'pip/_vendor/requests/compat.py'
adding 'pip/_vendor/requests/cookies.py'
adding 'pip/_vendor/requests/exceptions.py'
adding 'pip/_vendor/requests/help.py'
adding 'pip/_vendor/requests/hooks.py'
adding 'pip/_vendor/requests/models.py'
adding 'pip/_vendor/requests/packages.py'
adding 'pip/_vendor/requests/sessions.py'
adding 'pip/_vendor/requests/status_codes.py'
adding 'pip/_vendor/requests/structures.py'
adding 'pip/_vendor/requests/utils.py'
adding 'pip/_vendor/resolvelib/__init__.py'
adding 'pip/_vendor/resolvelib/providers.py'
adding 'pip/_vendor/resolvelib/reporters.py'
adding 'pip/_vendor/resolvelib/resolvers.py'
adding 'pip/_vendor/resolvelib/structs.py'
adding 'pip/_vendor/resolvelib/compat/__init__.py'
adding 'pip/_vendor/resolvelib/compat/collections_abc.py'
adding 'pip/_vendor/toml/__init__.py'
adding 'pip/_vendor/toml/decoder.py'
adding 'pip/_vendor/toml/encoder.py'
adding 'pip/_vendor/toml/ordered.py'
adding 'pip/_vendor/toml/tz.py'
adding 'pip/_vendor/urllib3/__init__.py'
adding 'pip/_vendor/urllib3/_collections.py'
adding 'pip/_vendor/urllib3/_version.py'
adding 'pip/_vendor/urllib3/connection.py'
adding 'pip/_vendor/urllib3/connectionpool.py'
adding 'pip/_vendor/urllib3/exceptions.py'
adding 'pip/_vendor/urllib3/fields.py'
adding 'pip/_vendor/urllib3/filepost.py'
adding 'pip/_vendor/urllib3/poolmanager.py'
adding 'pip/_vendor/urllib3/request.py'
adding 'pip/_vendor/urllib3/response.py'
adding 'pip/_vendor/urllib3/contrib/__init__.py'
adding 'pip/_vendor/urllib3/contrib/_appengine_environ.py'
adding 'pip/_vendor/urllib3/contrib/appengine.py'
adding 'pip/_vendor/urllib3/contrib/ntlmpool.py'
adding 'pip/_vendor/urllib3/contrib/pyopenssl.py'
adding 'pip/_vendor/urllib3/contrib/securetransport.py'
adding 'pip/_vendor/urllib3/contrib/socks.py'
adding 'pip/_vendor/urllib3/contrib/_securetransport/__init__.py'
adding 'pip/_vendor/urllib3/contrib/_securetransport/bindings.py'
adding 'pip/_vendor/urllib3/contrib/_securetransport/low_level.py'
adding 'pip/_vendor/urllib3/packages/__init__.py'
adding 'pip/_vendor/urllib3/packages/six.py'
adding 'pip/_vendor/urllib3/packages/backports/__init__.py'
adding 'pip/_vendor/urllib3/packages/backports/makefile.py'
adding 'pip/_vendor/urllib3/packages/ssl_match_hostname/__init__.py'
adding 'pip/_vendor/urllib3/packages/ssl_match_hostname/_implementation.py'
adding 'pip/_vendor/urllib3/util/__init__.py'
adding 'pip/_vendor/urllib3/util/connection.py'
adding 'pip/_vendor/urllib3/util/proxy.py'
adding 'pip/_vendor/urllib3/util/queue.py'
adding 'pip/_vendor/urllib3/util/request.py'
adding 'pip/_vendor/urllib3/util/response.py'
adding 'pip/_vendor/urllib3/util/retry.py'
adding 'pip/_vendor/urllib3/util/ssl_.py'
adding 'pip/_vendor/urllib3/util/ssltransport.py'
adding 'pip/_vendor/urllib3/util/timeout.py'
adding 'pip/_vendor/urllib3/util/url.py'
adding 'pip/_vendor/urllib3/util/wait.py'
adding 'pip/_vendor/webencodings/__init__.py'
adding 'pip/_vendor/webencodings/labels.py'
adding 'pip/_vendor/webencodings/mklabels.py'
adding 'pip/_vendor/webencodings/tests.py'
adding 'pip/_vendor/webencodings/x_user_defined.py'
adding 'pip-20.3.4.dist-info/LICENSE.txt'
adding 'pip-20.3.4.dist-info/METADATA'
adding 'pip-20.3.4.dist-info/WHEEL'
adding 'pip-20.3.4.dist-info/entry_points.txt'
adding 'pip-20.3.4.dist-info/top_level.txt'
adding 'pip-20.3.4.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/pip-20.3.4-source/dist /build/pip-20.3.4-source
DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support pip 21.0 will remove support for this functionality.
Processing ./pip-20.3.4-py2.py3-none-any.whl
Installing collected packages: pip
Successfully installed pip-20.3.4
/build/pip-20.3.4-source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xvsppbh7kq4vlq2d6jv1xpjhkm2j113i-python2.7-pip-20.3.4
checking for references to /build/ in /nix/store/xvsppbh7kq4vlq2d6jv1xpjhkm2j113i-python2.7-pip-20.3.4...
patching script interpreter paths in /nix/store/xvsppbh7kq4vlq2d6jv1xpjhkm2j113i-python2.7-pip-20.3.4
stripping (with command strip and flags -S -p) in  /nix/store/xvsppbh7kq4vlq2d6jv1xpjhkm2j113i-python2.7-pip-20.3.4/lib /nix/store/xvsppbh7kq4vlq2d6jv1xpjhkm2j113i-python2.7-pip-20.3.4/bin
Rewriting #!/nix/store/sg8jaxzkipg3kyahi2n3v8zw83ydx6gx-python-2.7.18.7/bin/python2.7 to #!/nix/store/sg8jaxzkipg3kyahi2n3v8zw83ydx6gx-python-2.7.18.7
wrapping `/nix/store/xvsppbh7kq4vlq2d6jv1xpjhkm2j113i-python2.7-pip-20.3.4/bin/pip2.7'...
Rewriting #!/nix/store/sg8jaxzkipg3kyahi2n3v8zw83ydx6gx-python-2.7.18.7/bin/python2.7 to #!/nix/store/sg8jaxzkipg3kyahi2n3v8zw83ydx6gx-python-2.7.18.7
wrapping `/nix/store/xvsppbh7kq4vlq2d6jv1xpjhkm2j113i-python2.7-pip-20.3.4/bin/pip2'...
Rewriting #!/nix/store/sg8jaxzkipg3kyahi2n3v8zw83ydx6gx-python-2.7.18.7/bin/python2.7 to #!/nix/store/sg8jaxzkipg3kyahi2n3v8zw83ydx6gx-python-2.7.18.7
wrapping `/nix/store/xvsppbh7kq4vlq2d6jv1xpjhkm2j113i-python2.7-pip-20.3.4/bin/pip'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
pythonCatchConflictsPhase
  File "/nix/store/qzdnf36li7zrnr95dhpc1w1i61ifw4s6-catch_conflicts.py", line 16
    f"{dist._normalized_name} {dist.version} ({dist._path})"
                                                           ^
SyntaxError: invalid syntax
```
