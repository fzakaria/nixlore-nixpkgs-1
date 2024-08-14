From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3pkgs: Add missing maintainers field
Date: Wed, 14 Aug 2024 03:13:44 +0000
Message-ID: <334527.patch.51fddc623a6e@nixpkgs.nixlore.dev>
In-Reply-To: <334527@nixpkgs.nixlore.dev>
References: <334527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334527/commits/51fddc623a6eba4650fa1990cfffce816499149b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/acme-tiny/default.nix         | 1 +
 pkgs/development/python-modules/aiofiles/default.nix          | 1 +
 pkgs/development/python-modules/aiohttp-swagger/default.nix   | 1 +
 pkgs/development/python-modules/aioresponses/default.nix      | 1 +
 pkgs/development/python-modules/alabaster/default.nix         | 1 +
 pkgs/development/python-modules/amqplib/default.nix           | 1 +
 pkgs/development/python-modules/ansi/default.nix              | 1 +
 pkgs/development/python-modules/appdirs/default.nix           | 1 +
 pkgs/development/python-modules/area/default.nix              | 1 +
 pkgs/development/python-modules/argon2-cffi/default.nix       | 1 +
 pkgs/development/python-modules/args/default.nix              | 1 +
 pkgs/development/python-modules/aspy-yaml/default.nix         | 1 +
 pkgs/development/python-modules/async-timeout/default.nix     | 1 +
 pkgs/development/python-modules/audioread/default.nix         | 1 +
 pkgs/development/python-modules/augeas/default.nix            | 1 +
 pkgs/development/python-modules/avro3k/default.nix            | 1 +
 pkgs/development/python-modules/backcall/default.nix          | 1 +
 pkgs/development/python-modules/basiciw/default.nix           | 1 +
 pkgs/development/python-modules/bcdoc/default.nix             | 1 +
 pkgs/development/python-modules/bech32/default.nix            | 1 +
 .../python-modules/betamax-serializers/default.nix            | 1 +
 pkgs/development/python-modules/bibtexparser/default.nix      | 1 +
 pkgs/development/python-modules/binaryornot/default.nix       | 1 +
 pkgs/development/python-modules/bkcharts/default.nix          | 1 +
 pkgs/development/python-modules/btchip-python/default.nix     | 1 +
 pkgs/development/python-modules/chai/default.nix              | 1 +
 pkgs/development/python-modules/characteristic/default.nix    | 1 +
 pkgs/development/python-modules/click-threading/default.nix   | 1 +
 pkgs/development/python-modules/clickclick/default.nix        | 1 +
 pkgs/development/python-modules/cmdline/default.nix           | 1 +
 pkgs/development/python-modules/cock/default.nix              | 1 +
 pkgs/development/python-modules/colanderalchemy/default.nix   | 1 +
 pkgs/development/python-modules/colorclass/default.nix        | 1 +
 pkgs/development/python-modules/colour/default.nix            | 1 +
 pkgs/development/python-modules/commonmark/default.nix        | 1 +
 pkgs/development/python-modules/contexter/default.nix         | 4 +++-
 pkgs/development/python-modules/cookies/default.nix           | 1 +
 pkgs/development/python-modules/coverage/default.nix          | 1 +
 pkgs/development/python-modules/coveralls/default.nix         | 1 +
 pkgs/development/python-modules/cppy/default.nix              | 1 +
 pkgs/development/python-modules/crayons/default.nix           | 1 +
 pkgs/development/python-modules/crcmod/default.nix            | 1 +
 pkgs/development/python-modules/cssmin/default.nix            | 1 +
 pkgs/development/python-modules/cycler/default.nix            | 1 +
 pkgs/development/python-modules/cython/0.nix                  | 1 +
 pkgs/development/python-modules/cytoolz/default.nix           | 1 +
 pkgs/development/python-modules/daemonize/default.nix         | 1 +
 pkgs/development/python-modules/datashape/default.nix         | 1 +
 pkgs/development/python-modules/dazl/default.nix              | 1 +
 pkgs/development/python-modules/deprecation/default.nix       | 1 +
 pkgs/development/python-modules/dicttoxml/default.nix         | 1 +
 pkgs/development/python-modules/discid/default.nix            | 1 +
 pkgs/development/python-modules/dissononce/default.nix        | 1 +
 pkgs/development/python-modules/django-colorful/default.nix   | 1 +
 .../python-modules/django-contrib-comments/default.nix        | 1 +
 pkgs/development/python-modules/django-csp/default.nix        | 1 +
 pkgs/development/python-modules/django-environ/default.nix    | 1 +
 pkgs/development/python-modules/django-extensions/default.nix | 1 +
 pkgs/development/python-modules/django-gravatar2/default.nix  | 1 +
 .../python-modules/django-multiselectfield/default.nix        | 1 +
 pkgs/development/python-modules/django-paintstore/default.nix | 1 +
 pkgs/development/python-modules/django-pglocks/default.nix    | 1 +
 pkgs/development/python-modules/django-raster/default.nix     | 1 +
 pkgs/development/python-modules/django-sesame/default.nix     | 1 +
 pkgs/development/python-modules/django-sites/default.nix      | 1 +
 .../development/python-modules/django-soft-delete/default.nix | 1 +
 pkgs/development/python-modules/django-tagging/default.nix    | 1 +
 pkgs/development/python-modules/djmail/default.nix            | 1 +
 pkgs/development/python-modules/docker-pycreds/default.nix    | 1 +
 pkgs/development/python-modules/dockerpty/default.nix         | 1 +
 pkgs/development/python-modules/docopt/default.nix            | 1 +
 pkgs/development/python-modules/dot2tex/default.nix           | 1 +
 pkgs/development/python-modules/ds4drv/default.nix            | 1 +
 pkgs/development/python-modules/dwdwfsapi/default.nix         | 1 +
 pkgs/development/python-modules/easydict/default.nix          | 1 +
 pkgs/development/python-modules/ecdsa/default.nix             | 1 +
 pkgs/development/python-modules/ecpy/default.nix              | 1 +
 pkgs/development/python-modules/eggdeps/default.nix           | 1 +
 pkgs/development/python-modules/enum34/default.nix            | 1 +
 pkgs/development/python-modules/enzyme/default.nix            | 1 +
 pkgs/development/python-modules/epc/default.nix               | 1 +
 pkgs/development/python-modules/ethtool/default.nix           | 1 +
 pkgs/development/python-modules/extras/default.nix            | 1 +
 pkgs/development/python-modules/favicon/default.nix           | 1 +
 pkgs/development/python-modules/fenics/default.nix            | 1 +
 pkgs/development/python-modules/fixtures/default.nix          | 1 +
 .../python-modules/flake8-future-import/default.nix           | 1 +
 pkgs/development/python-modules/flaky/default.nix             | 1 +
 pkgs/development/python-modules/flask-common/default.nix      | 1 +
 pkgs/development/python-modules/flask-mail/default.nix        | 1 +
 pkgs/development/python-modules/flit/default.nix              | 1 +
 pkgs/development/python-modules/fluent-logger/default.nix     | 1 +
 pkgs/development/python-modules/fn/default.nix                | 1 +
 pkgs/development/python-modules/funcparserlib/default.nix     | 1 +
 pkgs/development/python-modules/fusepy/default.nix            | 1 +
 pkgs/development/python-modules/gdata/default.nix             | 1 +
 pkgs/development/python-modules/genshi/default.nix            | 1 +
 pkgs/development/python-modules/genzshcomp/default.nix        | 1 +
 pkgs/development/python-modules/gflags/default.nix            | 1 +
 pkgs/development/python-modules/github-webhook/default.nix    | 1 +
 pkgs/development/python-modules/globus-sdk/default.nix        | 1 +
 pkgs/development/python-modules/gmpy/default.nix              | 1 +
 pkgs/development/python-modules/gnureadline/default.nix       | 1 +
 pkgs/development/python-modules/greenlet/default.nix          | 1 +
 pkgs/development/python-modules/gssapi/default.nix            | 1 +
 pkgs/development/python-modules/hdbscan/default.nix           | 1 +
 pkgs/development/python-modules/helpdev/default.nix           | 1 +
 pkgs/development/python-modules/helper/default.nix            | 1 +
 pkgs/development/python-modules/hsaudiotag3k/default.nix      | 1 +
 pkgs/development/python-modules/httpretty/default.nix         | 1 +
 pkgs/development/python-modules/httpx-ws/default.nix          | 1 +
 pkgs/development/python-modules/hug/default.nix               | 1 +
 pkgs/development/python-modules/hypchat/default.nix           | 4 ++++
 pkgs/development/python-modules/i3-py/default.nix             | 1 +
 pkgs/development/python-modules/idna/default.nix              | 1 +
 pkgs/development/python-modules/imagesize/default.nix         | 1 +
 pkgs/development/python-modules/inotify/default.nix           | 1 +
 pkgs/development/python-modules/iocapture/default.nix         | 1 +
 pkgs/development/python-modules/iowait/default.nix            | 1 +
 pkgs/development/python-modules/iptools/default.nix           | 1 +
 pkgs/development/python-modules/ipyparallel/default.nix       | 1 +
 pkgs/development/python-modules/ipython-genutils/default.nix  | 1 +
 pkgs/development/python-modules/ipywidgets/default.nix        | 1 +
 pkgs/development/python-modules/isodate/default.nix           | 1 +
 pkgs/development/python-modules/itsdangerous/default.nix      | 1 +
 pkgs/development/python-modules/jaraco-classes/default.nix    | 1 +
 pkgs/development/python-modules/jaraco-itertools/default.nix  | 1 +
 pkgs/development/python-modules/jaraco-stream/default.nix     | 4 ++++
 pkgs/development/python-modules/jaydebeapi/default.nix        | 1 +
 pkgs/development/python-modules/jpype1/default.nix            | 1 +
 pkgs/development/python-modules/jsondate/default.nix          | 1 +
 pkgs/development/python-modules/jsondiff/default.nix          | 1 +
 pkgs/development/python-modules/jsonpath-rw/default.nix       | 1 +
 pkgs/development/python-modules/jsonpickle/default.nix        | 1 +
 pkgs/development/python-modules/jsonpointer/default.nix       | 1 +
 pkgs/development/python-modules/jupyter-packaging/default.nix | 1 +
 pkgs/development/python-modules/jupyter-sphinx/default.nix    | 1 +
 pkgs/development/python-modules/jupyter/default.nix           | 1 +
 .../python-modules/jupyterhub-ldapauthenticator/default.nix   | 1 +
 pkgs/development/python-modules/keepalive/default.nix         | 1 +
 .../development/python-modules/keras-applications/default.nix | 1 +
 .../python-modules/keras-preprocessing/default.nix            | 1 +
 pkgs/development/python-modules/kerberos/default.nix          | 1 +
 pkgs/development/python-modules/langcodes/default.nix         | 1 +
 pkgs/development/python-modules/latexcodec/default.nix        | 1 +
 pkgs/development/python-modules/lazr/config.nix               | 1 +
 pkgs/development/python-modules/lazr/delegates.nix            | 1 +
 pkgs/development/python-modules/lazy-object-proxy/default.nix | 1 +
 pkgs/development/python-modules/lazy/default.nix              | 1 +
 pkgs/development/python-modules/lcov-cobertura/default.nix    | 1 +
 pkgs/development/python-modules/ldappool/default.nix          | 1 +
 pkgs/development/python-modules/ledger-bitcoin/default.nix    | 1 +
 pkgs/development/python-modules/ledgercomm/default.nix        | 1 +
 pkgs/development/python-modules/libarchive-c/default.nix      | 1 +
 pkgs/development/python-modules/line-profiler/default.nix     | 1 +
 pkgs/development/python-modules/linecache2/default.nix        | 1 +
 pkgs/development/python-modules/linuxfd/default.nix           | 1 +
 pkgs/development/python-modules/llvmlite/default.nix          | 1 +
 pkgs/development/python-modules/lockfile/default.nix          | 1 +
 pkgs/development/python-modules/logster/default.nix           | 1 +
 pkgs/development/python-modules/mailcap-fix/default.nix       | 1 +
 pkgs/development/python-modules/mailchimp/default.nix         | 1 +
 pkgs/development/python-modules/manuel/default.nix            | 1 +
 pkgs/development/python-modules/marisa-trie/default.nix       | 1 +
 pkgs/development/python-modules/mecab-python3/default.nix     | 1 +
 pkgs/development/python-modules/meinheld/default.nix          | 1 +
 pkgs/development/python-modules/meld3/default.nix             | 1 +
 pkgs/development/python-modules/memory-profiler/default.nix   | 1 +
 pkgs/development/python-modules/mesonpep517/default.nix       | 1 +
 pkgs/development/python-modules/mmpython/default.nix          | 1 +
 pkgs/development/python-modules/mock-open/default.nix         | 1 +
 pkgs/development/python-modules/modestmaps/default.nix        | 1 +
 pkgs/development/python-modules/mongodict/default.nix         | 1 +
 pkgs/development/python-modules/monotonic/default.nix         | 1 +
 pkgs/development/python-modules/moretools/default.nix         | 1 +
 pkgs/development/python-modules/mplfinance/default.nix        | 1 +
 pkgs/development/python-modules/mplleaflet/default.nix        | 1 +
 pkgs/development/python-modules/multi-key-dict/default.nix    | 1 +
 pkgs/development/python-modules/multipledispatch/default.nix  | 1 +
 pkgs/development/python-modules/munch/default.nix             | 1 +
 pkgs/development/python-modules/mwoauth/default.nix           | 1 +
 pkgs/development/python-modules/nbclassic/default.nix         | 1 +
 pkgs/development/python-modules/networkx/default.nix          | 1 +
 pkgs/development/python-modules/nevow/default.nix             | 1 +
 pkgs/development/python-modules/nidaqmx/default.nix           | 1 +
 pkgs/development/python-modules/nilearn/default.nix           | 1 +
 pkgs/development/python-modules/nine/default.nix              | 1 +
 pkgs/development/python-modules/nipy/default.nix              | 1 +
 pkgs/development/python-modules/ntplib/default.nix            | 1 +
 pkgs/development/python-modules/nuitka/default.nix            | 1 +
 pkgs/development/python-modules/numba/default.nix             | 1 +
 pkgs/development/python-modules/numpy/1.nix                   | 1 +
 pkgs/development/python-modules/numpydoc/default.nix          | 1 +
 pkgs/development/python-modules/oauth/default.nix             | 1 +
 pkgs/development/python-modules/oauth2client/default.nix      | 1 +
 pkgs/development/python-modules/odfpy/default.nix             | 1 +
 pkgs/development/python-modules/offtrac/default.nix           | 1 +
 pkgs/development/python-modules/ofxclient/default.nix         | 1 +
 pkgs/development/python-modules/ofxparse/default.nix          | 1 +
 pkgs/development/python-modules/ofxtools/default.nix          | 1 +
 .../python-modules/onnxconverter-common/default.nix           | 1 +
 pkgs/development/python-modules/openant/default.nix           | 1 +
 .../python-modules/openapi-spec-validator/default.nix         | 1 +
 .../opentelemetry-exporter-prometheus/default.nix             | 1 +
 .../opentelemetry-semantic-conventions/default.nix            | 1 +
 .../python-modules/opentelemetry-test-utils/default.nix       | 1 +
 pkgs/development/python-modules/oset/default.nix              | 1 +
 pkgs/development/python-modules/pamela/default.nix            | 1 +
 pkgs/development/python-modules/pandocfilters/default.nix     | 1 +
 pkgs/development/python-modules/parso/default.nix             | 1 +
 pkgs/development/python-modules/partd/default.nix             | 1 +
 pkgs/development/python-modules/pdfkit/default.nix            | 1 +
 pkgs/development/python-modules/pep517/default.nix            | 1 +
 pkgs/development/python-modules/pexif/default.nix             | 1 +
 pkgs/development/python-modules/pgpdump/default.nix           | 1 +
 pkgs/development/python-modules/pickleshare/default.nix       | 1 +
 pkgs/development/python-modules/pid/default.nix               | 1 +
 pkgs/development/python-modules/pika-pool/default.nix         | 1 +
 pkgs/development/python-modules/pillowfight/default.nix       | 1 +
 pkgs/development/python-modules/pip/default.nix               | 1 +
 pkgs/development/python-modules/pipetools/default.nix         | 1 +
 pkgs/development/python-modules/pkuseg/default.nix            | 1 +
 pkgs/development/python-modules/plaster/default.nix           | 4 ++++
 pkgs/development/python-modules/plone-testing/default.nix     | 1 +
 pkgs/development/python-modules/pluginbase/default.nix        | 1 +
 pkgs/development/python-modules/ply/default.nix               | 1 +
 pkgs/development/python-modules/plyvel/default.nix            | 1 +
 pkgs/development/python-modules/podcats/default.nix           | 1 +
 pkgs/development/python-modules/polib/default.nix             | 1 +
 pkgs/development/python-modules/portend/default.nix           | 1 +
 pkgs/development/python-modules/power/default.nix             | 1 +
 pkgs/development/python-modules/powerline/default.nix         | 1 +
 pkgs/development/python-modules/poyo/default.nix              | 1 +
 pkgs/development/python-modules/process-tests/default.nix     | 1 +
 pkgs/development/python-modules/proglog/default.nix           | 1 +
 pkgs/development/python-modules/ptest/default.nix             | 1 +
 pkgs/development/python-modules/pushbullet-py/default.nix     | 1 +
 pkgs/development/python-modules/pweave/default.nix            | 1 +
 pkgs/development/python-modules/py-stringmatching/default.nix | 1 +
 pkgs/development/python-modules/py/default.nix                | 1 +
 pkgs/development/python-modules/py3dns/default.nix            | 1 +
 pkgs/development/python-modules/pyaes/default.nix             | 1 +
 pkgs/development/python-modules/pyalgotrade/default.nix       | 1 +
 pkgs/development/python-modules/pyaudio/default.nix           | 1 +
 pkgs/development/python-modules/pybtex-docutils/default.nix   | 1 +
 pkgs/development/python-modules/pybtex/default.nix            | 1 +
 pkgs/development/python-modules/pycairo/default.nix           | 1 +
 pkgs/development/python-modules/pycategories/infix.nix        | 1 +
 pkgs/development/python-modules/pychart/default.nix           | 1 +
 pkgs/development/python-modules/pycosat/default.nix           | 1 +
 pkgs/development/python-modules/pycrypto/default.nix          | 1 +
 pkgs/development/python-modules/pycups/default.nix            | 1 +
 pkgs/development/python-modules/pydenticon/default.nix        | 1 +
 pkgs/development/python-modules/pydispatcher/default.nix      | 1 +
 pkgs/development/python-modules/pyechonest/default.nix        | 1 +
 pkgs/development/python-modules/pyemd/default.nix             | 1 +
 pkgs/development/python-modules/pyenchant/default.nix         | 1 +
 pkgs/development/python-modules/pyfantom/default.nix          | 1 +
 pkgs/development/python-modules/pyfribidi/default.nix         | 1 +
 pkgs/development/python-modules/pyftgl/default.nix            | 1 +
 pkgs/development/python-modules/pyglet/default.nix            | 1 +
 .../python-modules/pygments-markdown-lexer/default.nix        | 1 +
 pkgs/development/python-modules/pygreat/default.nix           | 1 +
 pkgs/development/python-modules/pygtail/default.nix           | 1 +
 pkgs/development/python-modules/pyicu/default.nix             | 1 +
 pkgs/development/python-modules/pyinotify/default.nix         | 1 +
 pkgs/development/python-modules/pyinputevent/default.nix      | 1 +
 pkgs/development/python-modules/pyjwkest/default.nix          | 4 ++++
 pkgs/development/python-modules/pylibacl/default.nix          | 1 +
 pkgs/development/python-modules/pylibconfig2/default.nix      | 1 +
 pkgs/development/python-modules/pyliblo/default.nix           | 1 +
 pkgs/development/python-modules/pymacaroons/default.nix       | 1 +
 pkgs/development/python-modules/pympler/default.nix           | 1 +
 pkgs/development/python-modules/pymvglive/default.nix         | 1 +
 pkgs/development/python-modules/pymysqlsa/default.nix         | 1 +
 pkgs/development/python-modules/pynac/default.nix             | 1 +
 pkgs/development/python-modules/pynamecheap/default.nix       | 1 +
 pkgs/development/python-modules/pynest2d/default.nix          | 1 +
 pkgs/development/python-modules/pyopengl/default.nix          | 1 +
 pkgs/development/python-modules/pypeg2/default.nix            | 1 +
 pkgs/development/python-modules/pyphen/default.nix            | 1 +
 pkgs/development/python-modules/pyplatec/default.nix          | 1 +
 .../development/python-modules/pyproject-metadata/default.nix | 1 +
 pkgs/development/python-modules/pyptlib/default.nix           | 1 +
 pkgs/development/python-modules/pyquery/default.nix           | 1 +
 pkgs/development/python-modules/pyrfc3339/default.nix         | 1 +
 pkgs/development/python-modules/pysftp/default.nix            | 1 +
 pkgs/development/python-modules/pysolr/default.nix            | 1 +
 pkgs/development/python-modules/pysrt/default.nix             | 1 +
 pkgs/development/python-modules/pystemmer/default.nix         | 1 +
 pkgs/development/python-modules/pytest-catchlog/default.nix   | 1 +
 pkgs/development/python-modules/pytest-cov/default.nix        | 1 +
 pkgs/development/python-modules/pytest-django/default.nix     | 1 +
 pkgs/development/python-modules/pytest-expect/default.nix     | 1 +
 pkgs/development/python-modules/pytest-flakes/default.nix     | 1 +
 .../python-modules/pytest-raisesregexp/default.nix            | 1 +
 .../development/python-modules/pytest-subtesthack/default.nix | 1 +
 pkgs/development/python-modules/pytest-tornado/default.nix    | 1 +
 pkgs/development/python-modules/pytest-warnings/default.nix   | 1 +
 pkgs/development/python-modules/pytestcache/default.nix       | 1 +
 pkgs/development/python-modules/python-ctags3/default.nix     | 1 +
 pkgs/development/python-modules/python-editor/default.nix     | 1 +
 pkgs/development/python-modules/python-etcd/default.nix       | 1 +
 pkgs/development/python-modules/python-ldap/default.nix       | 1 +
 .../python-modules/python-linux-procfs/default.nix            | 1 +
 pkgs/development/python-modules/python-lzf/default.nix        | 1 +
 pkgs/development/python-modules/python-oauth2/default.nix     | 1 +
 .../python-modules/python-simple-hipchat/default.nix          | 1 +
 pkgs/development/python-modules/python-wifi/default.nix       | 1 +
 pkgs/development/python-modules/python3-openid/default.nix    | 1 +
 pkgs/development/python-modules/pythondialog/default.nix      | 1 +
 pkgs/development/python-modules/pytzdata/default.nix          | 1 +
 pkgs/development/python-modules/pywatchman/default.nix        | 1 +
 pkgs/development/python-modules/pywavelets/default.nix        | 1 +
 pkgs/development/python-modules/pyx/default.nix               | 1 +
 pkgs/development/python-modules/pyxattr/default.nix           | 1 +
 pkgs/development/python-modules/pyxlsb/default.nix            | 1 +
 pkgs/development/python-modules/qtpy/default.nix              | 1 +
 pkgs/development/python-modules/random2/default.nix           | 1 +
 pkgs/development/python-modules/re-assert/default.nix         | 1 +
 .../python-modules/readthedocs-sphinx-ext/default.nix         | 1 +
 pkgs/development/python-modules/recommonmark/default.nix      | 1 +
 .../python-modules/recursive-pth-loader/default.nix           | 1 +
 pkgs/development/python-modules/redis/default.nix             | 1 +
 pkgs/development/python-modules/reikna/default.nix            | 1 +
 pkgs/development/python-modules/repocheck/default.nix         | 1 +
 pkgs/development/python-modules/requests-download/default.nix | 1 +
 .../python-modules/restructuredtext-lint/default.nix          | 1 +
 pkgs/development/python-modules/rethinkdb/default.nix         | 1 +
 pkgs/development/python-modules/retry-decorator/default.nix   | 1 +
 pkgs/development/python-modules/retry/default.nix             | 1 +
 pkgs/development/python-modules/robot-detection/default.nix   | 1 +
 .../python-modules/robotframework-sshlibrary/default.nix      | 1 +
 pkgs/development/python-modules/robotsuite/default.nix        | 1 +
 pkgs/development/python-modules/rocket-errbot/default.nix     | 1 +
 pkgs/development/python-modules/roku/default.nix              | 1 +
 pkgs/development/python-modules/roman/default.nix             | 1 +
 pkgs/development/python-modules/rpdb/default.nix              | 1 +
 pkgs/development/python-modules/rsa/default.nix               | 1 +
 pkgs/development/python-modules/rtslib/default.nix            | 1 +
 pkgs/development/python-modules/seaborn/default.nix           | 1 +
 pkgs/development/python-modules/sentinel/default.nix          | 1 +
 pkgs/development/python-modules/sepaxml/default.nix           | 1 +
 pkgs/development/python-modules/setuptools-git/default.nix    | 1 +
 pkgs/development/python-modules/simplebayes/default.nix       | 1 +
 pkgs/development/python-modules/simplegeneric/default.nix     | 1 +
 pkgs/development/python-modules/skl2onnx/default.nix          | 1 +
 pkgs/development/python-modules/sleekxmpp/default.nix         | 1 +
 pkgs/development/python-modules/slob/default.nix              | 1 +
 pkgs/development/python-modules/sniffio/default.nix           | 1 +
 pkgs/development/python-modules/snowballstemmer/default.nix   | 1 +
 pkgs/development/python-modules/socksipy-branch/default.nix   | 1 +
 pkgs/development/python-modules/sorl-thumbnail/default.nix    | 1 +
 pkgs/development/python-modules/sounddevice/default.nix       | 1 +
 pkgs/development/python-modules/soundfile/default.nix         | 1 +
 pkgs/development/python-modules/sparqlwrapper/default.nix     | 1 +
 pkgs/development/python-modules/sphinx-rtd-theme/default.nix  | 1 +
 pkgs/development/python-modules/sphinx-testing/default.nix    | 1 +
 .../python-modules/sphinxcontrib-httpdomain/default.nix       | 1 +
 .../python-modules/sphinxcontrib-newsfeed/default.nix         | 1 +
 .../python-modules/sphinxcontrib-websupport/default.nix       | 1 +
 pkgs/development/python-modules/sqlalchemy-i18n/default.nix   | 1 +
 pkgs/development/python-modules/sqlalchemy/1_4.nix            | 1 +
 pkgs/development/python-modules/sqlalchemy/default.nix        | 1 +
 pkgs/development/python-modules/sqlparse/default.nix          | 1 +
 pkgs/development/python-modules/srsly/default.nix             | 1 +
 pkgs/development/python-modules/statsmodels/default.nix       | 1 +
 pkgs/development/python-modules/svgwrite/default.nix          | 1 +
 pkgs/development/python-modules/swagger-ui-bundle/default.nix | 1 +
 pkgs/development/python-modules/tabulate/default.nix          | 1 +
 pkgs/development/python-modules/telegram/default.nix          | 1 +
 pkgs/development/python-modules/termcolor/default.nix         | 1 +
 pkgs/development/python-modules/terminaltables/default.nix    | 1 +
 pkgs/development/python-modules/termstyle/default.nix         | 1 +
 pkgs/development/python-modules/testpath/default.nix          | 1 +
 pkgs/development/python-modules/testrepository/default.nix    | 1 +
 pkgs/development/python-modules/testresources/default.nix     | 1 +
 pkgs/development/python-modules/testscenarios/default.nix     | 1 +
 pkgs/development/python-modules/testtools/default.nix         | 1 +
 pkgs/development/python-modules/text-unidecode/default.nix    | 1 +
 pkgs/development/python-modules/textacy/default.nix           | 1 +
 pkgs/development/python-modules/tflearn/default.nix           | 1 +
 pkgs/development/python-modules/threadpool/default.nix        | 1 +
 pkgs/development/python-modules/tiledb/default.nix            | 1 +
 pkgs/development/python-modules/tilestache/default.nix        | 1 +
 pkgs/development/python-modules/timelib/default.nix           | 1 +
 pkgs/development/python-modules/timeout-decorator/default.nix | 1 +
 pkgs/development/python-modules/tlsh/default.nix              | 1 +
 pkgs/development/python-modules/tlslite/default.nix           | 1 +
 pkgs/development/python-modules/tokenlib/default.nix          | 1 +
 pkgs/development/python-modules/toolz/default.nix             | 1 +
 pkgs/development/python-modules/tornado/4.nix                 | 1 +
 pkgs/development/python-modules/tornado/5.nix                 | 1 +
 pkgs/development/python-modules/tqdm/default.nix              | 1 +
 pkgs/development/python-modules/traceback2/default.nix        | 1 +
 pkgs/development/python-modules/traitlets/default.nix         | 1 +
 pkgs/development/python-modules/tunigo/default.nix            | 1 +
 pkgs/development/python-modules/twine/default.nix             | 1 +
 pkgs/development/python-modules/u-msgpack-python/default.nix  | 1 +
 pkgs/development/python-modules/umalqurra/default.nix         | 1 +
 pkgs/development/python-modules/unpaddedbase64/default.nix    | 1 +
 pkgs/development/python-modules/update-checker/default.nix    | 1 +
 pkgs/development/python-modules/update-copyright/default.nix  | 1 +
 pkgs/development/python-modules/vcversioner/default.nix       | 1 +
 pkgs/development/python-modules/vega-datasets/default.nix     | 1 +
 pkgs/development/python-modules/versiontools/default.nix      | 1 +
 pkgs/development/python-modules/veryprettytable/default.nix   | 1 +
 pkgs/development/python-modules/virtualenvwrapper/default.nix | 1 +
 pkgs/development/python-modules/vmprof/default.nix            | 1 +
 pkgs/development/python-modules/weasyprint/default.nix        | 1 +
 pkgs/development/python-modules/webencodings/default.nix      | 1 +
 pkgs/development/python-modules/whichcraft/default.nix        | 1 +
 .../development/python-modules/widgetsnbextension/default.nix | 1 +
 pkgs/development/python-modules/wordfreq/default.nix          | 1 +
 pkgs/development/python-modules/xdot/default.nix              | 1 +
 pkgs/development/python-modules/xlrd/default.nix              | 1 +
 pkgs/development/python-modules/yapsy/default.nix             | 1 +
 pkgs/development/python-modules/z3c-checkversions/default.nix | 1 +
 pkgs/development/python-modules/zeep/default.nix              | 1 +
 pkgs/development/python-modules/zetup/default.nix             | 1 +
 .../python-modules/zope-deferredimport/default.nix            | 1 +
 pkgs/development/python-modules/zope-hookable/default.nix     | 1 +
 422 files changed, 436 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/acme-tiny/default.nix b/pkgs/development/python-modules/acme-tiny/default.nix
index 368bb2cc2f85..f5b3ebb43c40 100644
--- a/pkgs/development/python-modules/acme-tiny/default.nix
+++ b/pkgs/development/python-modules/acme-tiny/default.nix
@@ -44,5 +44,6 @@ buildPythonPackage rec {
     mainProgram = "acme-tiny";
     homepage = "https://github.com/diafygi/acme-tiny";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/aiofiles/default.nix b/pkgs/development/python-modules/aiofiles/default.nix
index a80581bc3088..4ee42c4750e7 100644
--- a/pkgs/development/python-modules/aiofiles/default.nix
+++ b/pkgs/development/python-modules/aiofiles/default.nix
@@ -46,5 +46,6 @@ buildPythonPackage rec {
     description = "File support for asyncio";
     homepage = "https://github.com/Tinche/aiofiles";
     license = with licenses; [ asl20 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
index 0b7dc5c6ea2e..38efa14ff07a 100644
--- a/pkgs/development/python-modules/aiohttp-swagger/default.nix
+++ b/pkgs/development/python-modules/aiohttp-swagger/default.nix
@@ -54,5 +54,6 @@ buildPythonPackage rec {
     description = "Swagger API Documentation builder for aiohttp";
     homepage = "https://github.com/cr0hn/aiohttp-swagger";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 5b102d463171..1df84ce55a42 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage rec {
     description = "Helper to mock/fake web requests in python aiohttp package";
     homepage = "https://github.com/pnuckowski/aioresponses";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/alabaster/default.nix b/pkgs/development/python-modules/alabaster/default.nix
index 5c935659ca08..cedd466e07ae 100644
--- a/pkgs/development/python-modules/alabaster/default.nix
+++ b/pkgs/development/python-modules/alabaster/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/bitprophet/alabaster";
     description = "Sphinx theme";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/amqplib/default.nix b/pkgs/development/python-modules/amqplib/default.nix
index 60c66e241491..eb837f2ca476 100644
--- a/pkgs/development/python-modules/amqplib/default.nix
+++ b/pkgs/development/python-modules/amqplib/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/barryp/py-amqplib";
     description = "Python client for the Advanced Message Queuing Procotol (AMQP)";
     license = licenses.lgpl21;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ansi/default.nix b/pkgs/development/python-modules/ansi/default.nix
index 282fcd04e0a5..d1d3bc79414e 100644
--- a/pkgs/development/python-modules/ansi/default.nix
+++ b/pkgs/development/python-modules/ansi/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     description = "ANSI cursor movement and graphics";
     homepage = "https://github.com/tehmaze/ansi/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/appdirs/default.nix b/pkgs/development/python-modules/appdirs/default.nix
index dff911c89dae..e8289722058f 100644
--- a/pkgs/development/python-modules/appdirs/default.nix
+++ b/pkgs/development/python-modules/appdirs/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Python module for determining appropriate platform-specific dirs";
     homepage = "https://github.com/ActiveState/appdirs";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/area/default.nix b/pkgs/development/python-modules/area/default.nix
index 39b0ccd26cc2..4c2933209257 100644
--- a/pkgs/development/python-modules/area/default.nix
+++ b/pkgs/development/python-modules/area/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Calculate the area inside of any GeoJSON geometry. This is a port of Mapbox’s geojson-area for Python";
     homepage = "https://github.com/scisco/area";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/argon2-cffi/default.nix b/pkgs/development/python-modules/argon2-cffi/default.nix
index 2ab26082ad16..101019e0eb4f 100644
--- a/pkgs/development/python-modules/argon2-cffi/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
     description = "Secure Password Hashes for Python";
     homepage = "https://argon2-cffi.readthedocs.io/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/args/default.nix b/pkgs/development/python-modules/args/default.nix
index 28170c20e92c..3c6a96d33044 100644
--- a/pkgs/development/python-modules/args/default.nix
+++ b/pkgs/development/python-modules/args/default.nix
@@ -17,5 +17,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Command Arguments for Humans";
     homepage = "https://github.com/kennethreitz/args";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/aspy-yaml/default.nix b/pkgs/development/python-modules/aspy-yaml/default.nix
index 5387b50c108d..5bfb1e45285a 100644
--- a/pkgs/development/python-modules/aspy-yaml/default.nix
+++ b/pkgs/development/python-modules/aspy-yaml/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Few extensions to pyyaml";
     homepage = "https://github.com/asottile/aspy.yaml";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/async-timeout/default.nix b/pkgs/development/python-modules/async-timeout/default.nix
index bc7c535947c0..6a0c0ed44459 100644
--- a/pkgs/development/python-modules/async-timeout/default.nix
+++ b/pkgs/development/python-modules/async-timeout/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Timeout context manager for asyncio programs";
     homepage = "https://github.com/aio-libs/async_timeout/";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/audioread/default.nix b/pkgs/development/python-modules/audioread/default.nix
index fc3bd9b2c43e..f635df638212 100644
--- a/pkgs/development/python-modules/audioread/default.nix
+++ b/pkgs/development/python-modules/audioread/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Cross-platform audio decoding";
     homepage = "https://github.com/sampsyo/audioread";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/augeas/default.nix b/pkgs/development/python-modules/augeas/default.nix
index 6154b82465b9..fba9d05c4650 100644
--- a/pkgs/development/python-modules/augeas/default.nix
+++ b/pkgs/development/python-modules/augeas/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
     description = "Pure python bindings for augeas";
     homepage = "https://github.com/hercules-team/python-augeas";
     license = licenses.lgpl2Plus;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/avro3k/default.nix b/pkgs/development/python-modules/avro3k/default.nix
index cc85bb4611a6..abfb13dd275c 100644
--- a/pkgs/development/python-modules/avro3k/default.nix
+++ b/pkgs/development/python-modules/avro3k/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     description = "Serialization and RPC framework";
     mainProgram = "avro";
     homepage = "https://pypi.python.org/pypi/avro3k/";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/backcall/default.nix b/pkgs/development/python-modules/backcall/default.nix
index ca1f30956a1c..0836d20ae65d 100644
--- a/pkgs/development/python-modules/backcall/default.nix
+++ b/pkgs/development/python-modules/backcall/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Specifications for callback functions passed in to an API";
     homepage = "https://github.com/takluyver/backcall";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/basiciw/default.nix b/pkgs/development/python-modules/basiciw/default.nix
index 45b1d5407db4..f877cf53e0ea 100644
--- a/pkgs/development/python-modules/basiciw/default.nix
+++ b/pkgs/development/python-modules/basiciw/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/enkore/basiciw";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/bcdoc/default.nix b/pkgs/development/python-modules/bcdoc/default.nix
index 5d1c96392d0b..be58848af01f 100644
--- a/pkgs/development/python-modules/bcdoc/default.nix
+++ b/pkgs/development/python-modules/bcdoc/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/boto/bcdoc";
     license = licenses.asl20;
+    maintainers = [ ];
     description = "ReST document generation tools for botocore";
   };
 }
diff --git a/pkgs/development/python-modules/bech32/default.nix b/pkgs/development/python-modules/bech32/default.nix
index faed8e5615ff..0c53cf9b4b18 100644
--- a/pkgs/development/python-modules/bech32/default.nix
+++ b/pkgs/development/python-modules/bech32/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://pypi.org/project/bech32/";
     license = with licenses; [ mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/betamax-serializers/default.nix b/pkgs/development/python-modules/betamax-serializers/default.nix
index ca2494faa78f..82c721e2612f 100644
--- a/pkgs/development/python-modules/betamax-serializers/default.nix
+++ b/pkgs/development/python-modules/betamax-serializers/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     homepage = "https://gitlab.com/betamax/serializers";
     description = "Set of third-party serializers for Betamax";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/bibtexparser/default.nix b/pkgs/development/python-modules/bibtexparser/default.nix
index 38dcd4a705f2..1a35f6f75848 100644
--- a/pkgs/development/python-modules/bibtexparser/default.nix
+++ b/pkgs/development/python-modules/bibtexparser/default.nix
@@ -34,5 +34,6 @@ buildPythonPackage rec {
       lgpl3Only # or
       bsd3
     ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/binaryornot/default.nix b/pkgs/development/python-modules/binaryornot/default.nix
index dd57a7885aac..92c2ffdfac4b 100644
--- a/pkgs/development/python-modules/binaryornot/default.nix
+++ b/pkgs/development/python-modules/binaryornot/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/audreyr/binaryornot";
     description = "Ultra-lightweight pure Python package to check if a file is binary or text";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/bkcharts/default.nix b/pkgs/development/python-modules/bkcharts/default.nix
index 737535ce3cf6..0efcb9a36adb 100644
--- a/pkgs/development/python-modules/bkcharts/default.nix
+++ b/pkgs/development/python-modules/bkcharts/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "High level chart types built on top of Bokeh";
     homepage = "https://github.com/bokeh/bkcharts";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/btchip-python/default.nix b/pkgs/development/python-modules/btchip-python/default.nix
index a15708b79394..6ca4a57b064b 100644
--- a/pkgs/development/python-modules/btchip-python/default.nix
+++ b/pkgs/development/python-modules/btchip-python/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     description = "Python communication library for Ledger Hardware Wallet products";
     homepage = "https://github.com/LedgerHQ/btchip-python";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/chai/default.nix b/pkgs/development/python-modules/chai/default.nix
index 756a2ab0868b..b6fba0820fcb 100644
--- a/pkgs/development/python-modules/chai/default.nix
+++ b/pkgs/development/python-modules/chai/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Mocking, stubbing and spying framework for python";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/characteristic/default.nix b/pkgs/development/python-modules/characteristic/default.nix
index 93e18a068244..a92ec49adb79 100644
--- a/pkgs/development/python-modules/characteristic/default.nix
+++ b/pkgs/development/python-modules/characteristic/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
   meta = {
     description = "Python attributes without boilerplate";
     homepage = "https://characteristic.readthedocs.org";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/click-threading/default.nix b/pkgs/development/python-modules/click-threading/default.nix
index b69c7f7c93aa..057b98e72ff2 100644
--- a/pkgs/development/python-modules/click-threading/default.nix
+++ b/pkgs/development/python-modules/click-threading/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/click-contrib/click-threading/";
     description = "Multithreaded Click apps made easy";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
index 117e5c0c4196..ca532f034d2e 100644
--- a/pkgs/development/python-modules/clickclick/default.nix
+++ b/pkgs/development/python-modules/clickclick/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
     description = "Click command line utilities";
     homepage = "https://github.com/hjacobs/python-clickclick/";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/cmdline/default.nix b/pkgs/development/python-modules/cmdline/default.nix
index 82b901c1ce72..63e0436d0e15 100644
--- a/pkgs/development/python-modules/cmdline/default.nix
+++ b/pkgs/development/python-modules/cmdline/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Utilities for consistent command line tools";
     homepage = "https://github.com/rca/cmdline";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/cock/default.nix b/pkgs/development/python-modules/cock/default.nix
index 762521b0c867..ef186d472f38 100644
--- a/pkgs/development/python-modules/cock/default.nix
+++ b/pkgs/development/python-modules/cock/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pohmelie/cock";
     description = "Configuration file with click";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/colanderalchemy/default.nix b/pkgs/development/python-modules/colanderalchemy/default.nix
index ca1243078f35..12d6bf2b5279 100644
--- a/pkgs/development/python-modules/colanderalchemy/default.nix
+++ b/pkgs/development/python-modules/colanderalchemy/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Autogenerate Colander schemas based on SQLAlchemy models";
     homepage = "https://github.com/stefanofontanelli/ColanderAlchemy";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/colorclass/default.nix b/pkgs/development/python-modules/colorclass/default.nix
index 016aaacc1355..9f1d9d446f99 100644
--- a/pkgs/development/python-modules/colorclass/default.nix
+++ b/pkgs/development/python-modules/colorclass/default.nix
@@ -20,6 +20,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/Robpol86/colorclass";
     license = licenses.mit;
+    maintainers = [ ];
     description = "Automatic support for console colors";
   };
 }
diff --git a/pkgs/development/python-modules/colour/default.nix b/pkgs/development/python-modules/colour/default.nix
index de2006bacb2d..f22310ed5898 100644
--- a/pkgs/development/python-modules/colour/default.nix
+++ b/pkgs/development/python-modules/colour/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     description = "Converts and manipulates common color representation (RGB, HSV, web, ...)";
     homepage = "https://github.com/vaab/colour";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/commonmark/default.nix b/pkgs/development/python-modules/commonmark/default.nix
index 2d7b83782730..74b2e1df8427 100644
--- a/pkgs/development/python-modules/commonmark/default.nix
+++ b/pkgs/development/python-modules/commonmark/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     mainProgram = "cmark";
     homepage = "https://github.com/rolandshoemaker/CommonMark-py";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/contexter/default.nix b/pkgs/development/python-modules/contexter/default.nix
index 5ca090e91901..6a6592737dea 100644
--- a/pkgs/development/python-modules/contexter/default.nix
+++ b/pkgs/development/python-modules/contexter/default.nix
@@ -14,5 +14,7 @@ buildPythonPackage rec {
     sha256 = "c730890b1a915051414a6350d8ea1cddca7d01d8f756badedb30b9bf305ea0a8";
   };
 
-  meta = with lib; { };
+  meta = with lib; {
+    maintainers = [ ];
+  };
 }
diff --git a/pkgs/development/python-modules/cookies/default.nix b/pkgs/development/python-modules/cookies/default.nix
index bd58002178d1..e5ef85f34131 100644
--- a/pkgs/development/python-modules/cookies/default.nix
+++ b/pkgs/development/python-modules/cookies/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "Friendlier RFC 6265-compliant cookie parser/renderer";
     homepage = "https://github.com/sashahart/cookies";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 7e366cf49725..e8d0ab9d304a 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     description = "Code coverage measurement for python";
     homepage = "https://coverage.readthedocs.io/";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/coveralls/default.nix b/pkgs/development/python-modules/coveralls/default.nix
index c59dd631bf08..8b54000b3348 100644
--- a/pkgs/development/python-modules/coveralls/default.nix
+++ b/pkgs/development/python-modules/coveralls/default.nix
@@ -63,5 +63,6 @@ buildPythonPackage rec {
     mainProgram = "coveralls";
     homepage = "https://github.com/coveralls-clients/coveralls-python";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/cppy/default.nix b/pkgs/development/python-modules/cppy/default.nix
index f2fd2f3012cc..56b0c5a7c561 100644
--- a/pkgs/development/python-modules/cppy/default.nix
+++ b/pkgs/development/python-modules/cppy/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "C++ headers for C extension development";
     homepage = "https://github.com/nucleic/cppy";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/crayons/default.nix b/pkgs/development/python-modules/crayons/default.nix
index 30810bb9d224..4a18fc8245c2 100644
--- a/pkgs/development/python-modules/crayons/default.nix
+++ b/pkgs/development/python-modules/crayons/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "TextUI colors for Python";
     homepage = "https://github.com/kennethreitz/crayons";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/crcmod/default.nix b/pkgs/development/python-modules/crcmod/default.nix
index beff240c986e..c47c18a91a2b 100644
--- a/pkgs/development/python-modules/crcmod/default.nix
+++ b/pkgs/development/python-modules/crcmod/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Python module for generating objects that compute the Cyclic Redundancy Check (CRC)";
     homepage = "https://crcmod.sourceforge.net/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/cssmin/default.nix b/pkgs/development/python-modules/cssmin/default.nix
index 84b4b9fe2964..ea1489ea2c63 100644
--- a/pkgs/development/python-modules/cssmin/default.nix
+++ b/pkgs/development/python-modules/cssmin/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     mainProgram = "cssmin";
     homepage = "https://github.com/zacharyvoase/cssmin";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/cycler/default.nix b/pkgs/development/python-modules/cycler/default.nix
index fae2ae30b336..7a04897291c2 100644
--- a/pkgs/development/python-modules/cycler/default.nix
+++ b/pkgs/development/python-modules/cycler/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "Composable style cycles";
     homepage = "https://github.com/matplotlib/cycler";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
index a484892c0040..57e3cffc73f8 100644
--- a/pkgs/development/python-modules/cython/0.nix
+++ b/pkgs/development/python-modules/cython/0.nix
@@ -98,5 +98,6 @@ buildPythonPackage rec {
     description = "Optimising static compiler for both the Python programming language and the extended Cython programming language";
     homepage = "https://cython.org";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/cytoolz/default.nix b/pkgs/development/python-modules/cytoolz/default.nix
index 574e717759e7..8c883d373666 100644
--- a/pkgs/development/python-modules/cytoolz/default.nix
+++ b/pkgs/development/python-modules/cytoolz/default.nix
@@ -48,5 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pytoolz/cytoolz/";
     description = "Cython implementation of Toolz: High performance functional utilities";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/daemonize/default.nix b/pkgs/development/python-modules/daemonize/default.nix
index c71b3be58701..c990793d4c59 100644
--- a/pkgs/development/python-modules/daemonize/default.nix
+++ b/pkgs/development/python-modules/daemonize/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Library to enable your code run as a daemon process on Unix-like systems";
     homepage = "https://github.com/thesharp/daemonize";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/datashape/default.nix b/pkgs/development/python-modules/datashape/default.nix
index 7077087d3587..1a80feae8a84 100644
--- a/pkgs/development/python-modules/datashape/default.nix
+++ b/pkgs/development/python-modules/datashape/default.nix
@@ -72,5 +72,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ContinuumIO/datashape";
     description = "Data description language";
     license = lib.licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dazl/default.nix b/pkgs/development/python-modules/dazl/default.nix
index 3c1c982b74a5..cd4b50d3ce56 100644
--- a/pkgs/development/python-modules/dazl/default.nix
+++ b/pkgs/development/python-modules/dazl/default.nix
@@ -70,5 +70,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "High-level Ledger API client for Daml ledgers";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/deprecation/default.nix b/pkgs/development/python-modules/deprecation/default.nix
index 7c3715cbfe78..9f3792116aa2 100644
--- a/pkgs/development/python-modules/deprecation/default.nix
+++ b/pkgs/development/python-modules/deprecation/default.nix
@@ -34,5 +34,6 @@ buildPythonPackage rec {
     description = "Library to handle automated deprecations";
     homepage = "https://deprecation.readthedocs.io/";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dicttoxml/default.nix b/pkgs/development/python-modules/dicttoxml/default.nix
index 43ef9df09820..3a8435a09de4 100644
--- a/pkgs/development/python-modules/dicttoxml/default.nix
+++ b/pkgs/development/python-modules/dicttoxml/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Converts a Python dictionary or other native data type into a valid XML string";
     homepage = "https://github.com/quandyfactory/dicttoxml";
     license = lib.licenses.gpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index 83cc31223521..c87dd73a9ad0 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     description = "Python binding of libdiscid";
     homepage = "https://python-discid.readthedocs.org/";
     license = licenses.lgpl3Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dissononce/default.nix b/pkgs/development/python-modules/dissononce/default.nix
index b4745c059465..408d88244668 100644
--- a/pkgs/development/python-modules/dissononce/default.nix
+++ b/pkgs/development/python-modules/dissononce/default.nix
@@ -32,6 +32,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://pypi.org/project/dissononce/";
     license = licenses.mit;
+    maintainers = [ ];
     description = "Python implementation for Noise Protocol Framework";
   };
 }
diff --git a/pkgs/development/python-modules/django-colorful/default.nix b/pkgs/development/python-modules/django-colorful/default.nix
index 6318cc8d99bd..761e5c658a67 100644
--- a/pkgs/development/python-modules/django-colorful/default.nix
+++ b/pkgs/development/python-modules/django-colorful/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Django extension that provides database and form color fields";
     homepage = "https://github.com/charettes/django-colorful";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-contrib-comments/default.nix b/pkgs/development/python-modules/django-contrib-comments/default.nix
index ae5872b120b7..936705dbf42e 100644
--- a/pkgs/development/python-modules/django-contrib-comments/default.nix
+++ b/pkgs/development/python-modules/django-contrib-comments/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/django/django-contrib-comments";
     description = "Code formerly known as django.contrib.comments";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-csp/default.nix b/pkgs/development/python-modules/django-csp/default.nix
index 5c5920404fbc..ee9258832ff1 100644
--- a/pkgs/development/python-modules/django-csp/default.nix
+++ b/pkgs/development/python-modules/django-csp/default.nix
@@ -44,5 +44,6 @@ buildPythonPackage rec {
     description = "Adds Content-Security-Policy headers to Django";
     homepage = "https://github.com/mozilla/django-csp";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-environ/default.nix b/pkgs/development/python-modules/django-environ/default.nix
index 4820a064658e..9283889b4c5f 100644
--- a/pkgs/development/python-modules/django-environ/default.nix
+++ b/pkgs/development/python-modules/django-environ/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Utilize environment variables to configure your Django application";
     homepage = "https://github.com/joke2k/django-environ/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
index 8e10c4c1f567..180b08973946 100644
--- a/pkgs/development/python-modules/django-extensions/default.nix
+++ b/pkgs/development/python-modules/django-extensions/default.nix
@@ -91,5 +91,6 @@ buildPythonPackage rec {
     description = "Collection of custom extensions for the Django Framework";
     homepage = "https://github.com/django-extensions/django-extensions";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-gravatar2/default.nix b/pkgs/development/python-modules/django-gravatar2/default.nix
index 214a5ed4ddd0..6605da67eb40 100644
--- a/pkgs/development/python-modules/django-gravatar2/default.nix
+++ b/pkgs/development/python-modules/django-gravatar2/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "Essential Gravatar support for Django";
     homepage = "https://github.com/twaddington/django-gravatar";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-multiselectfield/default.nix b/pkgs/development/python-modules/django-multiselectfield/default.nix
index 9e7da31291a7..7f06194dcb3f 100644
--- a/pkgs/development/python-modules/django-multiselectfield/default.nix
+++ b/pkgs/development/python-modules/django-multiselectfield/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "django-multiselectfield";
     homepage = "https://github.com/goinnn/django-multiselectfield";
     license = lib.licenses.lgpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-paintstore/default.nix b/pkgs/development/python-modules/django-paintstore/default.nix
index 6d4dd2d36535..598a9488799a 100644
--- a/pkgs/development/python-modules/django-paintstore/default.nix
+++ b/pkgs/development/python-modules/django-paintstore/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "Django app that integrates jQuery ColorPicker with the Django admin";
     homepage = "https://github.com/gsiegman/django-paintstore";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-pglocks/default.nix b/pkgs/development/python-modules/django-pglocks/default.nix
index 0142c0d5bcef..e46ede0d122e 100644
--- a/pkgs/development/python-modules/django-pglocks/default.nix
+++ b/pkgs/development/python-modules/django-pglocks/default.nix
@@ -15,6 +15,7 @@ buildPythonPackage rec {
     description = "PostgreSQL locking context managers and functions for Django";
     homepage = "https://github.com/Xof/django-pglocks";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/django-raster/default.nix b/pkgs/development/python-modules/django-raster/default.nix
index fc59c21893e7..519c3d4da800 100644
--- a/pkgs/development/python-modules/django-raster/default.nix
+++ b/pkgs/development/python-modules/django-raster/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     description = "Basic raster data integration for Django";
     homepage = "https://github.com/geodesign/django-raster";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-sesame/default.nix b/pkgs/development/python-modules/django-sesame/default.nix
index 5aad0ccdc321..f21888b36edc 100644
--- a/pkgs/development/python-modules/django-sesame/default.nix
+++ b/pkgs/development/python-modules/django-sesame/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/aaugustin/django-sesame";
     changelog = "https://github.com/aaugustin/django-sesame/blob/${version}/docs/changelog.rst";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-sites/default.nix b/pkgs/development/python-modules/django-sites/default.nix
index e83ab1239f45..7ea7ea4b20af 100644
--- a/pkgs/development/python-modules/django-sites/default.nix
+++ b/pkgs/development/python-modules/django-sites/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
     description = "Alternative implementation of django sites framework";
     homepage = "https://github.com/niwinz/django-sites";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
     # has not been updated for django>=4.0
     broken = lib.versionAtLeast django.version "4";
   };
diff --git a/pkgs/development/python-modules/django-soft-delete/default.nix b/pkgs/development/python-modules/django-soft-delete/default.nix
index 05f2ebeb1c27..7a200d2de38c 100644
--- a/pkgs/development/python-modules/django-soft-delete/default.nix
+++ b/pkgs/development/python-modules/django-soft-delete/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Soft delete models, managers, queryset for Django";
     homepage = "https://github.com/san4ezy/django_softdelete";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-tagging/default.nix b/pkgs/development/python-modules/django-tagging/default.nix
index 405e7c806974..3c57066d865a 100644
--- a/pkgs/development/python-modules/django-tagging/default.nix
+++ b/pkgs/development/python-modules/django-tagging/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
   meta = {
     description = "Generic tagging application for Django projects";
     homepage = "https://github.com/Fantomas42/django-tagging";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/djmail/default.nix b/pkgs/development/python-modules/djmail/default.nix
index 432e09e41aee..61666d8abc59 100644
--- a/pkgs/development/python-modules/djmail/default.nix
+++ b/pkgs/development/python-modules/djmail/default.nix
@@ -17,6 +17,7 @@ buildPythonPackage rec {
     description = "Simple, powerfull and nonobstructive django email middleware";
     homepage = "https://github.com/bameda/djmail";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/docker-pycreds/default.nix b/pkgs/development/python-modules/docker-pycreds/default.nix
index 16b8a420f4a7..373a796d59ad 100644
--- a/pkgs/development/python-modules/docker-pycreds/default.nix
+++ b/pkgs/development/python-modules/docker-pycreds/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Python bindings for the docker credentials store API";
     homepage = "https://github.com/shin-/dockerpy-creds";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dockerpty/default.nix b/pkgs/development/python-modules/dockerpty/default.nix
index 0e4fe12546df..5adacf9b1b7e 100644
--- a/pkgs/development/python-modules/dockerpty/default.nix
+++ b/pkgs/development/python-modules/dockerpty/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Functionality needed to operate the pseudo-tty (PTY) allocated to a docker container";
     homepage = "https://github.com/d11wtq/dockerpty";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/docopt/default.nix b/pkgs/development/python-modules/docopt/default.nix
index 3f7c7c7a0ece..11159cbc6adb 100644
--- a/pkgs/development/python-modules/docopt/default.nix
+++ b/pkgs/development/python-modules/docopt/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Pythonic argument parser, that will make you smile";
     homepage = "http://docopt.org/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dot2tex/default.nix b/pkgs/development/python-modules/dot2tex/default.nix
index acd9bbc34a1f..c12ae93c379a 100644
--- a/pkgs/development/python-modules/dot2tex/default.nix
+++ b/pkgs/development/python-modules/dot2tex/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     mainProgram = "dot2tex";
     homepage = "https://github.com/kjellmf/dot2tex";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ds4drv/default.nix b/pkgs/development/python-modules/ds4drv/default.nix
index d4ebc468f9ef..512abb42142f 100644
--- a/pkgs/development/python-modules/ds4drv/default.nix
+++ b/pkgs/development/python-modules/ds4drv/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
     mainProgram = "ds4drv";
     homepage = "https://github.com/chrippa/ds4drv";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
index 8f72d8c974b7..7000294beec9 100644
--- a/pkgs/development/python-modules/dwdwfsapi/default.nix
+++ b/pkgs/development/python-modules/dwdwfsapi/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/stephan192/dwdwfsapi";
     changelog = "https://github.com/stephan192/dwdwfsapi/blob/v${version}/CHANGELOG.md";
     license = with licenses; [ mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/easydict/default.nix b/pkgs/development/python-modules/easydict/default.nix
index 2194fcf11246..c2e29cba9e4b 100644
--- a/pkgs/development/python-modules/easydict/default.nix
+++ b/pkgs/development/python-modules/easydict/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/makinacorpus/easydict";
     license = licenses.lgpl3;
     description = "Access dict values as attributes (works recursively)";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ecdsa/default.nix b/pkgs/development/python-modules/ecdsa/default.nix
index 85eee5a8a953..c6a21794621a 100644
--- a/pkgs/development/python-modules/ecdsa/default.nix
+++ b/pkgs/development/python-modules/ecdsa/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "ECDSA cryptographic signature library";
     homepage = "https://github.com/warner/python-ecdsa";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ecpy/default.nix b/pkgs/development/python-modules/ecpy/default.nix
index 208ff118c83b..a008783d88e2 100644
--- a/pkgs/development/python-modules/ecpy/default.nix
+++ b/pkgs/development/python-modules/ecpy/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     description = "Pure Pyhton Elliptic Curve Library";
     homepage = "https://github.com/ubinity/ECPy";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/eggdeps/default.nix b/pkgs/development/python-modules/eggdeps/default.nix
index 474c5fa036f7..3b450f461e48 100644
--- a/pkgs/development/python-modules/eggdeps/default.nix
+++ b/pkgs/development/python-modules/eggdeps/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     mainProgram = "eggdeps";
     homepage = "http://thomas-lotze.de/en/software/eggdeps/";
     license = licenses.zpl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/enum34/default.nix b/pkgs/development/python-modules/enum34/default.nix
index 940fe7af28d3..89d52188a68a 100644
--- a/pkgs/development/python-modules/enum34/default.nix
+++ b/pkgs/development/python-modules/enum34/default.nix
@@ -24,5 +24,6 @@ else
       homepage = "https://pypi.python.org/pypi/enum34";
       description = "Python 3.4 Enum backported to 3.3, 3.2, 3.1, 2.7, 2.6, 2.5, and 2.4";
       license = licenses.bsd0;
+      maintainers = [ ];
     };
   }
diff --git a/pkgs/development/python-modules/enzyme/default.nix b/pkgs/development/python-modules/enzyme/default.nix
index 5d969858c00f..6d6ce4879071 100644
--- a/pkgs/development/python-modules/enzyme/default.nix
+++ b/pkgs/development/python-modules/enzyme/default.nix
@@ -23,6 +23,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/Diaoul/enzyme";
     license = licenses.mit;
+    maintainers = [ ];
     description = "Python video metadata parser";
   };
 }
diff --git a/pkgs/development/python-modules/epc/default.nix b/pkgs/development/python-modules/epc/default.nix
index 81864a3de9f1..1e898b9ddfa2 100644
--- a/pkgs/development/python-modules/epc/default.nix
+++ b/pkgs/development/python-modules/epc/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     description = "EPC (RPC stack for Emacs Lisp) implementation in Python";
     homepage = "https://github.com/tkf/python-epc";
     license = licenses.gpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ethtool/default.nix b/pkgs/development/python-modules/ethtool/default.nix
index 497e6cc88851..f31f1219d476 100644
--- a/pkgs/development/python-modules/ethtool/default.nix
+++ b/pkgs/development/python-modules/ethtool/default.nix
@@ -53,5 +53,6 @@ buildPythonPackage rec {
     description = "Python bindings for the ethtool kernel interface";
     homepage = "https://github.com/fedora-python/python-ethtool";
     license = licenses.gpl2Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/extras/default.nix b/pkgs/development/python-modules/extras/default.nix
index d73a0c050ea7..c341dde09e5d 100644
--- a/pkgs/development/python-modules/extras/default.nix
+++ b/pkgs/development/python-modules/extras/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Useful extra bits for Python - things that should be in the standard library";
     homepage = "https://github.com/testing-cabal/extras";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/favicon/default.nix b/pkgs/development/python-modules/favicon/default.nix
index 46c951733710..136b729c68a9 100644
--- a/pkgs/development/python-modules/favicon/default.nix
+++ b/pkgs/development/python-modules/favicon/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/scottwernervt/favicon";
     changelog = "https://github.com/scottwernervt/favicon/blob/${version}/CHANGELOG.rst";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
index b2750f7a7054..a9f40d364bd1 100644
--- a/pkgs/development/python-modules/fenics/default.nix
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -286,6 +286,7 @@ let
       homepage = "https://fenicsproject.org/";
       platforms = lib.platforms.all;
       license = lib.licenses.lgpl3;
+      maintainers = [ ];
     };
   };
 in
diff --git a/pkgs/development/python-modules/fixtures/default.nix b/pkgs/development/python-modules/fixtures/default.nix
index ca122ad9c7db..206c1c56180e 100644
--- a/pkgs/development/python-modules/fixtures/default.nix
+++ b/pkgs/development/python-modules/fixtures/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/fixtures/";
     changelog = "https://github.com/testing-cabal/fixtures/blob/${version}/NEWS";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flake8-future-import/default.nix b/pkgs/development/python-modules/flake8-future-import/default.nix
index 8ea9f8c7d73d..206be41da18a 100644
--- a/pkgs/development/python-modules/flake8-future-import/default.nix
+++ b/pkgs/development/python-modules/flake8-future-import/default.nix
@@ -58,5 +58,6 @@ buildPythonPackage rec {
     description = "Flake8 extension to check for the imported __future__ modules to make it easier to have a consistent code base";
     homepage = "https://github.com/xZise/flake8-future-import";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flaky/default.nix b/pkgs/development/python-modules/flaky/default.nix
index ef6b8d64655c..c64c6100f232 100644
--- a/pkgs/development/python-modules/flaky/default.nix
+++ b/pkgs/development/python-modules/flaky/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/box/flaky";
     description = "Plugin for nose or py.test that automatically reruns flaky tests";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flask-common/default.nix b/pkgs/development/python-modules/flask-common/default.nix
index 00881d7d8fe5..5445de67fac1 100644
--- a/pkgs/development/python-modules/flask-common/default.nix
+++ b/pkgs/development/python-modules/flask-common/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "Flask extension with lots of common time-savers";
     homepage = "https://github.com/kennethreitz/flask-common";
     license = licenses.asl20; # XXX: setup.py lists BSD but git repo has Apache 2.0 LICENSE
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flask-mail/default.nix b/pkgs/development/python-modules/flask-mail/default.nix
index 0f1e4e227e6b..61b2f8dcc5ab 100644
--- a/pkgs/development/python-modules/flask-mail/default.nix
+++ b/pkgs/development/python-modules/flask-mail/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pallets-eco/flask-mail";
     changelog = "https://github.com/pallets-eco/flask-mail/blob/${src.rev}/CHANGES.md";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flit/default.nix b/pkgs/development/python-modules/flit/default.nix
index 9284de7d1184..20fca5b68c74 100644
--- a/pkgs/development/python-modules/flit/default.nix
+++ b/pkgs/development/python-modules/flit/default.nix
@@ -59,5 +59,6 @@ buildPythonPackage rec {
     mainProgram = "flit";
     homepage = "https://github.com/pypa/flit";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/fluent-logger/default.nix b/pkgs/development/python-modules/fluent-logger/default.nix
index 320cb1343f46..a407e55966fe 100644
--- a/pkgs/development/python-modules/fluent-logger/default.nix
+++ b/pkgs/development/python-modules/fluent-logger/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage rec {
     description = "Structured logger for Fluentd (Python)";
     homepage = "https://github.com/fluent/fluent-logger-python";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/fn/default.nix b/pkgs/development/python-modules/fn/default.nix
index 186937474c9f..5be12d124612 100644
--- a/pkgs/development/python-modules/fn/default.nix
+++ b/pkgs/development/python-modules/fn/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     '';
     homepage = "https://github.com/kachayev/fn.py";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/funcparserlib/default.nix b/pkgs/development/python-modules/funcparserlib/default.nix
index 4c67565fd5f3..ce3aa872dfa2 100644
--- a/pkgs/development/python-modules/funcparserlib/default.nix
+++ b/pkgs/development/python-modules/funcparserlib/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
     description = "Recursive descent parsing library based on functional combinators";
     homepage = "https://github.com/vlasovskikh/funcparserlib";
     license = licenses.mit;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
index 6e33666d6951..27de0de166ce 100644
--- a/pkgs/development/python-modules/fusepy/default.nix
+++ b/pkgs/development/python-modules/fusepy/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://github.com/terencehonles/fusepy";
     license = licenses.isc;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/gdata/default.nix b/pkgs/development/python-modules/gdata/default.nix
index e572a20f30f6..3e05209fe442 100644
--- a/pkgs/development/python-modules/gdata/default.nix
+++ b/pkgs/development/python-modules/gdata/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/gdata-python-client";
     description = "Python client library for Google data APIs";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/genshi/default.nix b/pkgs/development/python-modules/genshi/default.nix
index 78ee38cfa32a..a77aa444382b 100644
--- a/pkgs/development/python-modules/genshi/default.nix
+++ b/pkgs/development/python-modules/genshi/default.nix
@@ -34,5 +34,6 @@ buildPythonPackage rec {
     '';
     homepage = "https://genshi.edgewall.org/";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/genzshcomp/default.nix b/pkgs/development/python-modules/genzshcomp/default.nix
index 58e267927773..55d80b0969dd 100644
--- a/pkgs/development/python-modules/genzshcomp/default.nix
+++ b/pkgs/development/python-modules/genzshcomp/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     mainProgram = "genzshcomp";
     homepage = "https://bitbucket.org/hhatto/genzshcomp/";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/gflags/default.nix b/pkgs/development/python-modules/gflags/default.nix
index 7e205f85f881..4f6885f0ee40 100644
--- a/pkgs/development/python-modules/gflags/default.nix
+++ b/pkgs/development/python-modules/gflags/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/python-gflags";
     description = "Module for command line handling, similar to Google's gflags for C++";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/github-webhook/default.nix b/pkgs/development/python-modules/github-webhook/default.nix
index 5f01cdb0536f..88d11c517314 100644
--- a/pkgs/development/python-modules/github-webhook/default.nix
+++ b/pkgs/development/python-modules/github-webhook/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Framework for writing webhooks for GitHub";
     homepage = "https://github.com/bloomberg/python-github-webhook";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/globus-sdk/default.nix b/pkgs/development/python-modules/globus-sdk/default.nix
index 6f6256650872..d74cf78d84a3 100644
--- a/pkgs/development/python-modules/globus-sdk/default.nix
+++ b/pkgs/development/python-modules/globus-sdk/default.nix
@@ -49,5 +49,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/globus/globus-sdk-python";
     changelog = "https://github.com/globus/globus-sdk-python/releases/tag/${version}";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/gmpy/default.nix b/pkgs/development/python-modules/gmpy/default.nix
index d68f038ec3b9..820b0a16678b 100644
--- a/pkgs/development/python-modules/gmpy/default.nix
+++ b/pkgs/development/python-modules/gmpy/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "GMP or MPIR interface to Python 2.4+ and 3.x";
     homepage = "https://github.com/aleaxit/gmpy/";
     license = lib.licenses.lgpl21Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/gnureadline/default.nix b/pkgs/development/python-modules/gnureadline/default.nix
index f0db91f45cc0..de1a1f51339e 100644
--- a/pkgs/development/python-modules/gnureadline/default.nix
+++ b/pkgs/development/python-modules/gnureadline/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     description = "Standard Python readline extension statically linked against the GNU readline library";
     homepage = "https://github.com/ludwigschwardt/python-gnureadline";
     license = licenses.gpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
index 2ea828cd4174..d1356532f2f3 100644
--- a/pkgs/development/python-modules/greenlet/default.nix
+++ b/pkgs/development/python-modules/greenlet/default.nix
@@ -62,6 +62,7 @@ let
         psfl # src/greenlet/slp_platformselect.h & files in src/greenlet/platform/ directory
         mit
       ];
+      maintainers = [ ];
     };
   };
 in
diff --git a/pkgs/development/python-modules/gssapi/default.nix b/pkgs/development/python-modules/gssapi/default.nix
index 525cfa3208a6..d471346b4a66 100644
--- a/pkgs/development/python-modules/gssapi/default.nix
+++ b/pkgs/development/python-modules/gssapi/default.nix
@@ -79,5 +79,6 @@ buildPythonPackage rec {
     homepage = "https://pypi.python.org/pypi/gssapi";
     description = "Python GSSAPI Wrapper";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
index e56d4fd17123..7c239211b0e5 100644
--- a/pkgs/development/python-modules/hdbscan/default.nix
+++ b/pkgs/development/python-modules/hdbscan/default.nix
@@ -55,5 +55,6 @@ buildPythonPackage rec {
     description = "Hierarchical Density-Based Spatial Clustering of Applications with Noise, a clustering algorithm with a scikit-learn compatible API";
     homepage = "https://github.com/scikit-learn-contrib/hdbscan";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/helpdev/default.nix b/pkgs/development/python-modules/helpdev/default.nix
index 2faf262f6ed2..f70b82e7e3a7 100644
--- a/pkgs/development/python-modules/helpdev/default.nix
+++ b/pkgs/development/python-modules/helpdev/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Extracts information about the Python environment easily";
     mainProgram = "helpdev";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/helper/default.nix b/pkgs/development/python-modules/helper/default.nix
index 930d743b7bf0..4a8bba849775 100644
--- a/pkgs/development/python-modules/helper/default.nix
+++ b/pkgs/development/python-modules/helper/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "Development library for quickly writing configurable applications and daemons";
     homepage = "https://helper.readthedocs.org/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/hsaudiotag3k/default.nix b/pkgs/development/python-modules/hsaudiotag3k/default.nix
index 39d4546ee53e..04ace65963fe 100644
--- a/pkgs/development/python-modules/hsaudiotag3k/default.nix
+++ b/pkgs/development/python-modules/hsaudiotag3k/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Pure Python library that lets one to read metadata from media files";
     homepage = "http://hg.hardcoded.net/hsaudiotag/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/httpretty/default.nix b/pkgs/development/python-modules/httpretty/default.nix
index 0eb948bea474..de4aed45fd4b 100644
--- a/pkgs/development/python-modules/httpretty/default.nix
+++ b/pkgs/development/python-modules/httpretty/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage rec {
     homepage = "https://httpretty.readthedocs.org/";
     description = "HTTP client request mocking tool";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/httpx-ws/default.nix b/pkgs/development/python-modules/httpx-ws/default.nix
index b2aca0e00a94..67da31e066a5 100644
--- a/pkgs/development/python-modules/httpx-ws/default.nix
+++ b/pkgs/development/python-modules/httpx-ws/default.nix
@@ -64,5 +64,6 @@ buildPythonPackage rec {
     description = "WebSocket support for HTTPX";
     homepage = "https://github.com/frankie567/httpx-ws";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/hug/default.nix b/pkgs/development/python-modules/hug/default.nix
index 2bd9cc3a20db..9f4624e2e478 100644
--- a/pkgs/development/python-modules/hug/default.nix
+++ b/pkgs/development/python-modules/hug/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage rec {
     description = "Python framework that makes developing APIs as simple as possible, but no simpler";
     homepage = "https://github.com/hugapi/hug";
     license = licenses.mit;
+    maintainers = [ ];
     # Missing support for later falcon releases
     broken = true;
   };
diff --git a/pkgs/development/python-modules/hypchat/default.nix b/pkgs/development/python-modules/hypchat/default.nix
index a1e3a703955d..cce5c64ebf2e 100644
--- a/pkgs/development/python-modules/hypchat/default.nix
+++ b/pkgs/development/python-modules/hypchat/default.nix
@@ -24,4 +24,8 @@ buildPythonPackage rec {
     six
     python-dateutil
   ];
+
+  meta = {
+    maintainers = [ ];
+  };
 }
diff --git a/pkgs/development/python-modules/i3-py/default.nix b/pkgs/development/python-modules/i3-py/default.nix
index b90e0aeafafe..3059570e516a 100644
--- a/pkgs/development/python-modules/i3-py/default.nix
+++ b/pkgs/development/python-modules/i3-py/default.nix
@@ -21,6 +21,7 @@ buildPythonPackage rec {
     description = "Tools for i3 users and developers";
     homepage = "https://github.com/ziberna/i3-py";
     license = licenses.gpl3;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index e44da7b58abe..4371240657df 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/kjd/idna/releases/tag/v${version}";
     description = "Internationalized Domain Names in Applications (IDNA)";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/imagesize/default.nix b/pkgs/development/python-modules/imagesize/default.nix
index 4420190e98de..3669acd70481 100644
--- a/pkgs/development/python-modules/imagesize/default.nix
+++ b/pkgs/development/python-modules/imagesize/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Getting image size from png/jpeg/jpeg2000/gif file";
     homepage = "https://github.com/shibukawa/imagesize_py";
     license = with licenses; [ mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
index b5e3fd5acff8..7f0dfbf1aa95 100644
--- a/pkgs/development/python-modules/inotify/default.nix
+++ b/pkgs/development/python-modules/inotify/default.nix
@@ -40,6 +40,7 @@ buildPythonPackage {
     homepage = "https://github.com/dsoprea/PyInotify";
     description = "Monitor filesystems events on Linux platforms with inotify";
     license = lib.licenses.gpl2;
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/iocapture/default.nix b/pkgs/development/python-modules/iocapture/default.nix
index a36a01eeeead..8465a715a0fe 100644
--- a/pkgs/development/python-modules/iocapture/default.nix
+++ b/pkgs/development/python-modules/iocapture/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "Capture stdout, stderr easily";
     homepage = "https://github.com/oinume/iocapture";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/iowait/default.nix b/pkgs/development/python-modules/iowait/default.nix
index fe0a6a5f709a..b015d208f0d9 100644
--- a/pkgs/development/python-modules/iowait/default.nix
+++ b/pkgs/development/python-modules/iowait/default.nix
@@ -13,5 +13,6 @@ buildPythonPackage rec {
   meta = {
     description = "Platform-independent module for I/O completion events";
     homepage = "https://launchpad.net/python-iowait";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/iptools/default.nix b/pkgs/development/python-modules/iptools/default.nix
index c3d14b161c02..0dd2ff9285d1 100644
--- a/pkgs/development/python-modules/iptools/default.nix
+++ b/pkgs/development/python-modules/iptools/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     description = "Utilities for manipulating IP addresses including a class that can be used to include CIDR network blocks in Django's INTERNAL_IPS setting";
     homepage = "https://github.com/bd808/python-iptools";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ipyparallel/default.nix b/pkgs/development/python-modules/ipyparallel/default.nix
index 90a1aa3971a6..c479d10b9bf9 100644
--- a/pkgs/development/python-modules/ipyparallel/default.nix
+++ b/pkgs/development/python-modules/ipyparallel/default.nix
@@ -63,5 +63,6 @@ buildPythonPackage rec {
     homepage = "https://ipyparallel.readthedocs.io/";
     changelog = "https://github.com/ipython/ipyparallel/blob/${version}/docs/source/changelog.md";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ipython-genutils/default.nix b/pkgs/development/python-modules/ipython-genutils/default.nix
index 980e828c44a5..fea46a327923 100644
--- a/pkgs/development/python-modules/ipython-genutils/default.nix
+++ b/pkgs/development/python-modules/ipython-genutils/default.nix
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     description = "Vestigial utilities from IPython";
     homepage = "https://ipython.org/";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ipywidgets/default.nix b/pkgs/development/python-modules/ipywidgets/default.nix
index e21b5ac8bbf0..26535e48bbfb 100644
--- a/pkgs/development/python-modules/ipywidgets/default.nix
+++ b/pkgs/development/python-modules/ipywidgets/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     description = "IPython HTML widgets for Jupyter";
     homepage = "https://github.com/jupyter-widgets/ipywidgets";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/isodate/default.nix b/pkgs/development/python-modules/isodate/default.nix
index e48cdcc0e861..fac36b5e2b78 100644
--- a/pkgs/development/python-modules/isodate/default.nix
+++ b/pkgs/development/python-modules/isodate/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     description = "ISO 8601 date/time parser";
     homepage = "http://cheeseshop.python.org/pypi/isodate";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/itsdangerous/default.nix b/pkgs/development/python-modules/itsdangerous/default.nix
index 29d9ea285a55..ae2ddd6f7b5f 100644
--- a/pkgs/development/python-modules/itsdangerous/default.nix
+++ b/pkgs/development/python-modules/itsdangerous/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "Safely pass data to untrusted environments and back";
     homepage = "https://itsdangerous.palletsprojects.com";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jaraco-classes/default.nix b/pkgs/development/python-modules/jaraco-classes/default.nix
index e80c2add69f2..97263dc4b95a 100644
--- a/pkgs/development/python-modules/jaraco-classes/default.nix
+++ b/pkgs/development/python-modules/jaraco-classes/default.nix
@@ -34,5 +34,6 @@ buildPythonPackage rec {
     description = "Utility functions for Python class constructs";
     homepage = "https://github.com/jaraco/jaraco.classes";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jaraco-itertools/default.nix b/pkgs/development/python-modules/jaraco-itertools/default.nix
index 07c1cd338518..7972a4a78f01 100644
--- a/pkgs/development/python-modules/jaraco-itertools/default.nix
+++ b/pkgs/development/python-modules/jaraco-itertools/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     description = "Tools for working with iterables";
     homepage = "https://github.com/jaraco/jaraco.itertools";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jaraco-stream/default.nix b/pkgs/development/python-modules/jaraco-stream/default.nix
index a516bf33b0b3..b58e057511ea 100644
--- a/pkgs/development/python-modules/jaraco-stream/default.nix
+++ b/pkgs/development/python-modules/jaraco-stream/default.nix
@@ -21,4 +21,8 @@ buildPythonPackage rec {
   doCheck = false;
   buildInputs = [ setuptools-scm ];
   propagatedBuildInputs = [ six ];
+
+  meta = {
+    maintainers = [ ];
+  };
 }
diff --git a/pkgs/development/python-modules/jaydebeapi/default.nix b/pkgs/development/python-modules/jaydebeapi/default.nix
index 0f8b13535ca7..da718d00b9c3 100644
--- a/pkgs/development/python-modules/jaydebeapi/default.nix
+++ b/pkgs/development/python-modules/jaydebeapi/default.nix
@@ -21,6 +21,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/baztian/jaydebeapi";
     license = licenses.lgpl2;
+    maintainers = [ ];
     description = "Use JDBC database drivers from Python 2/3 or Jython with a DB-API";
   };
 }
diff --git a/pkgs/development/python-modules/jpype1/default.nix b/pkgs/development/python-modules/jpype1/default.nix
index d9c55f2cbc9b..2b26fb8cadbb 100644
--- a/pkgs/development/python-modules/jpype1/default.nix
+++ b/pkgs/development/python-modules/jpype1/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage rec {
       binaryBytecode
     ];
     license = licenses.asl20;
+    maintainers = [ ];
     description = "Python to Java bridge";
   };
 }
diff --git a/pkgs/development/python-modules/jsondate/default.nix b/pkgs/development/python-modules/jsondate/default.nix
index 91190c8528fa..75b8f0cc15b1 100644
--- a/pkgs/development/python-modules/jsondate/default.nix
+++ b/pkgs/development/python-modules/jsondate/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ilya-kolpakov/jsondate";
     description = "JSON with datetime handling";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jsondiff/default.nix b/pkgs/development/python-modules/jsondiff/default.nix
index 5b5f67ce5264..8496eae572fe 100644
--- a/pkgs/development/python-modules/jsondiff/default.nix
+++ b/pkgs/development/python-modules/jsondiff/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     mainProgram = "jdiff";
     homepage = "https://github.com/ZoomerAnalytics/jsondiff";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jsonpath-rw/default.nix b/pkgs/development/python-modules/jsonpath-rw/default.nix
index 7a7f07f063b4..18989751a4ef 100644
--- a/pkgs/development/python-modules/jsonpath-rw/default.nix
+++ b/pkgs/development/python-modules/jsonpath-rw/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "Robust and significantly extended implementation of JSONPath for Python, with a clear AST for metaprogramming";
     mainProgram = "jsonpath.py";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jsonpickle/default.nix b/pkgs/development/python-modules/jsonpickle/default.nix
index dfb40be4bb61..09dfc86ef34f 100644
--- a/pkgs/development/python-modules/jsonpickle/default.nix
+++ b/pkgs/development/python-modules/jsonpickle/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/jsonpickle/jsonpickle";
     homepage = "http://jsonpickle.github.io/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jsonpointer/default.nix b/pkgs/development/python-modules/jsonpointer/default.nix
index 5017a0da27d6..ae06e0c349bc 100644
--- a/pkgs/development/python-modules/jsonpointer/default.nix
+++ b/pkgs/development/python-modules/jsonpointer/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
     mainProgram = "jsonpointer";
     homepage = "https://github.com/stefankoegl/python-json-pointer";
     license = licenses.bsd2; # "Modified BSD license, says pypi"
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jupyter-packaging/default.nix b/pkgs/development/python-modules/jupyter-packaging/default.nix
index b4220824ae93..597a7845b570 100644
--- a/pkgs/development/python-modules/jupyter-packaging/default.nix
+++ b/pkgs/development/python-modules/jupyter-packaging/default.nix
@@ -68,5 +68,6 @@ buildPythonPackage rec {
     description = "Jupyter Packaging Utilities";
     homepage = "https://github.com/jupyter/jupyter-packaging";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jupyter-sphinx/default.nix b/pkgs/development/python-modules/jupyter-sphinx/default.nix
index cc5769b7c759..c9e6e13338b1 100644
--- a/pkgs/development/python-modules/jupyter-sphinx/default.nix
+++ b/pkgs/development/python-modules/jupyter-sphinx/default.nix
@@ -55,5 +55,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jupyter/jupyter-sphinx/";
     changelog = "https://github.com/jupyter/jupyter-sphinx/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/jupyter/default.nix b/pkgs/development/python-modules/jupyter/default.nix
index a3c9be651059..2ac5ce08944c 100644
--- a/pkgs/development/python-modules/jupyter/default.nix
+++ b/pkgs/development/python-modules/jupyter/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
     description = "Installs all the Jupyter components in one go";
     homepage = "https://jupyter.org/";
     license = licenses.bsd3;
+    maintainers = [ ];
     priority = 100; # This is a metapackage which is unimportant
   };
 }
diff --git a/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix b/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
index c4da40729c0f..08a26b18e5e0 100644
--- a/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
+++ b/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Simple LDAP Authenticator Plugin for JupyterHub";
     homepage = "https://github.com/jupyterhub/ldapauthenticator";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/keepalive/default.nix b/pkgs/development/python-modules/keepalive/default.nix
index 1228dc78f28e..96f8bfd63adb 100644
--- a/pkgs/development/python-modules/keepalive/default.nix
+++ b/pkgs/development/python-modules/keepalive/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "HTTP handler for `urllib` that supports HTTP 1.1 and keepalive";
     homepage = "https://github.com/wikier/keepalive";
     license = licenses.lgpl21Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/keras-applications/default.nix b/pkgs/development/python-modules/keras-applications/default.nix
index cdb3beb6a403..532eb690a615 100644
--- a/pkgs/development/python-modules/keras-applications/default.nix
+++ b/pkgs/development/python-modules/keras-applications/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     description = "Reference implementations of popular deep learning models";
     homepage = "https://github.com/keras-team/keras-applications";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/keras-preprocessing/default.nix b/pkgs/development/python-modules/keras-preprocessing/default.nix
index 0e9b0bf5187f..c74262942377 100644
--- a/pkgs/development/python-modules/keras-preprocessing/default.nix
+++ b/pkgs/development/python-modules/keras-preprocessing/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     description = "Easy data preprocessing and data augmentation for deep learning models";
     homepage = "https://github.com/keras-team/keras-preprocessing";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/kerberos/default.nix b/pkgs/development/python-modules/kerberos/default.nix
index 8f6f8c7682e0..e305423bbe78 100644
--- a/pkgs/development/python-modules/kerberos/default.nix
+++ b/pkgs/development/python-modules/kerberos/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
     description = "Kerberos high-level interface";
     homepage = "https://pypi.org/project/kerberos/";
     license = licenses.asl20;
+    maintainers = [ ];
     knownVulnerabilities = [ "CVE-2015-3206" ];
   };
 }
diff --git a/pkgs/development/python-modules/langcodes/default.nix b/pkgs/development/python-modules/langcodes/default.nix
index 342459baea45..43c87df8be97 100644
--- a/pkgs/development/python-modules/langcodes/default.nix
+++ b/pkgs/development/python-modules/langcodes/default.nix
@@ -46,5 +46,6 @@ buildPythonPackage rec {
     description = "Python toolkit for working with and comparing the standardized codes for languages";
     homepage = "https://github.com/georgkrause/langcodes";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/latexcodec/default.nix b/pkgs/development/python-modules/latexcodec/default.nix
index c2890bf591ec..8509d2259dc7 100644
--- a/pkgs/development/python-modules/latexcodec/default.nix
+++ b/pkgs/development/python-modules/latexcodec/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mcmtroffaes/latexcodec";
     description = "Lexer and codec to work with LaTeX code in Python";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/lazr/config.nix b/pkgs/development/python-modules/lazr/config.nix
index 1b5520b79b35..2d2679f225f1 100644
--- a/pkgs/development/python-modules/lazr/config.nix
+++ b/pkgs/development/python-modules/lazr/config.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     homepage = "https://launchpad.net/lazr.config";
     changelog = "https://git.launchpad.net/lazr.config/tree/NEWS.rst?h=${version}";
     license = licenses.lgpl3Only;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/lazr/delegates.nix b/pkgs/development/python-modules/lazr/delegates.nix
index 1ebec55d7d16..311163e2ef03 100644
--- a/pkgs/development/python-modules/lazr/delegates.nix
+++ b/pkgs/development/python-modules/lazr/delegates.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     homepage = "https://launchpad.net/lazr.delegates";
     changelog = "https://git.launchpad.net/lazr.delegates/tree/NEWS.rst?h=${version}";
     license = licenses.lgpl3Only;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/lazy-object-proxy/default.nix b/pkgs/development/python-modules/lazy-object-proxy/default.nix
index 33467e6f3b1e..df5d646a51d0 100644
--- a/pkgs/development/python-modules/lazy-object-proxy/default.nix
+++ b/pkgs/development/python-modules/lazy-object-proxy/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "Fast and thorough lazy object proxy";
     homepage = "https://github.com/ionelmc/python-lazy-object-proxy";
     license = with licenses; [ bsd2 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/lazy/default.nix b/pkgs/development/python-modules/lazy/default.nix
index a7baf15384cd..b69161f073bd 100644
--- a/pkgs/development/python-modules/lazy/default.nix
+++ b/pkgs/development/python-modules/lazy/default.nix
@@ -18,6 +18,7 @@ buildPythonPackage rec {
   meta = {
     description = "Lazy attributes for Python objects";
     license = lib.licenses.bsd2;
+    maintainers = [ ];
     homepage = "https://github.com/stefanholek/lazy";
   };
 }
diff --git a/pkgs/development/python-modules/lcov-cobertura/default.nix b/pkgs/development/python-modules/lcov-cobertura/default.nix
index f17dfec5900a..5704efd98b1d 100644
--- a/pkgs/development/python-modules/lcov-cobertura/default.nix
+++ b/pkgs/development/python-modules/lcov-cobertura/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     mainProgram = "lcov_cobertura";
     homepage = "https://eriwen.github.io/lcov-to-cobertura-xml/";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ldappool/default.nix b/pkgs/development/python-modules/ldappool/default.nix
index 8184d7cd433f..5e76f74b78bf 100644
--- a/pkgs/development/python-modules/ldappool/default.nix
+++ b/pkgs/development/python-modules/ldappool/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage rec {
       lgpl21Plus
       gpl2Plus
     ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ledger-bitcoin/default.nix b/pkgs/development/python-modules/ledger-bitcoin/default.nix
index fc22db58923b..cc87ff9d4393 100644
--- a/pkgs/development/python-modules/ledger-bitcoin/default.nix
+++ b/pkgs/development/python-modules/ledger-bitcoin/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage rec {
     description = "Client library for Ledger Bitcoin application";
     homepage = "https://github.com/LedgerHQ/app-bitcoin-new/tree/develop/bitcoin_client/ledger_bitcoin";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ledgercomm/default.nix b/pkgs/development/python-modules/ledgercomm/default.nix
index b23b29638558..b8d35f376e25 100644
--- a/pkgs/development/python-modules/ledgercomm/default.nix
+++ b/pkgs/development/python-modules/ledgercomm/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     mainProgram = "ledgercomm-send";
     homepage = "https://github.com/LedgerHQ/ledgercomm";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/libarchive-c/default.nix b/pkgs/development/python-modules/libarchive-c/default.nix
index 5338d892df34..cb1f94b1b12c 100644
--- a/pkgs/development/python-modules/libarchive-c/default.nix
+++ b/pkgs/development/python-modules/libarchive-c/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Changaco/python-libarchive-c";
     description = "Python interface to libarchive";
     license = licenses.cc0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/line-profiler/default.nix b/pkgs/development/python-modules/line-profiler/default.nix
index dce3a93374e0..f47484c89dd3 100644
--- a/pkgs/development/python-modules/line-profiler/default.nix
+++ b/pkgs/development/python-modules/line-profiler/default.nix
@@ -59,5 +59,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pyutils/line_profiler";
     changelog = "https://github.com/pyutils/line_profiler/blob/v${version}/CHANGELOG.rst";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/linecache2/default.nix b/pkgs/development/python-modules/linecache2/default.nix
index 2d183c3ef690..499247d9d27b 100644
--- a/pkgs/development/python-modules/linecache2/default.nix
+++ b/pkgs/development/python-modules/linecache2/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Backport of linecache to older supported Pythons";
     homepage = "https://github.com/testing-cabal/linecache2";
     license = licenses.psfl;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/linuxfd/default.nix b/pkgs/development/python-modules/linuxfd/default.nix
index 793059dbe540..03ee4e10c577 100644
--- a/pkgs/development/python-modules/linuxfd/default.nix
+++ b/pkgs/development/python-modules/linuxfd/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/FrankAbelbeck/linuxfd";
     platforms = lib.platforms.linux;
     license = with lib.licenses; [ lgpl3Plus ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
index 19941cd4b4a3..20fce9ff1065 100644
--- a/pkgs/development/python-modules/llvmlite/default.nix
+++ b/pkgs/development/python-modules/llvmlite/default.nix
@@ -58,5 +58,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/numba/llvmlite";
     homepage = "http://llvmlite.pydata.org/";
     license = lib.licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/lockfile/default.nix b/pkgs/development/python-modules/lockfile/default.nix
index 04e4bc881bfc..49d13ef5e478 100644
--- a/pkgs/development/python-modules/lockfile/default.nix
+++ b/pkgs/development/python-modules/lockfile/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "https://launchpad.net/pylockfile";
     description = "Platform-independent advisory file locking capability for Python applications";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/logster/default.nix b/pkgs/development/python-modules/logster/default.nix
index 19fa5b64b9ed..278b43ddd5dd 100644
--- a/pkgs/development/python-modules/logster/default.nix
+++ b/pkgs/development/python-modules/logster/default.nix
@@ -23,6 +23,7 @@ buildPythonPackage rec {
     description = "Parses log files, generates metrics for Graphite and Ganglia";
     mainProgram = "logster";
     license = licenses.gpl3Plus;
+    maintainers = [ ];
     homepage = "https://github.com/etsy/logster";
   };
 }
diff --git a/pkgs/development/python-modules/mailcap-fix/default.nix b/pkgs/development/python-modules/mailcap-fix/default.nix
index 102d1f51a144..c35ef4572c46 100644
--- a/pkgs/development/python-modules/mailcap-fix/default.nix
+++ b/pkgs/development/python-modules/mailcap-fix/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Patched mailcap module that conforms to RFC 1524";
     homepage = "https://github.com/michael-lazar/mailcap_fix";
     license = licenses.unlicense;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mailchimp/default.nix b/pkgs/development/python-modules/mailchimp/default.nix
index fc7e4a212b7c..15a5fd2c9b5e 100644
--- a/pkgs/development/python-modules/mailchimp/default.nix
+++ b/pkgs/development/python-modules/mailchimp/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     description = "CLI client and Python API library for the MailChimp email platform";
     homepage = "http://apidocs.mailchimp.com/api/2.0/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/manuel/default.nix b/pkgs/development/python-modules/manuel/default.nix
index 89a7dc660532..104837d75d01 100644
--- a/pkgs/development/python-modules/manuel/default.nix
+++ b/pkgs/development/python-modules/manuel/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage rec {
     description = "Documentation builder";
     homepage = "https://pypi.python.org/pypi/manuel";
     license = licenses.zpl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/marisa-trie/default.nix b/pkgs/development/python-modules/marisa-trie/default.nix
index 8001af18c0ff..1621b1e4aa8b 100644
--- a/pkgs/development/python-modules/marisa-trie/default.nix
+++ b/pkgs/development/python-modules/marisa-trie/default.nix
@@ -68,5 +68,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/kmike/marisa-trie";
     changelog = "https://github.com/pytries/marisa-trie/blob/${version}/CHANGES.rst";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mecab-python3/default.nix b/pkgs/development/python-modules/mecab-python3/default.nix
index 5eebd19f53cf..66c695938d8d 100644
--- a/pkgs/development/python-modules/mecab-python3/default.nix
+++ b/pkgs/development/python-modules/mecab-python3/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage rec {
       lgpl21
       bsd3
     ]; # any of the three
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/meinheld/default.nix b/pkgs/development/python-modules/meinheld/default.nix
index f29125287d7a..3860aa797e8d 100644
--- a/pkgs/development/python-modules/meinheld/default.nix
+++ b/pkgs/development/python-modules/meinheld/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "High performance asynchronous Python WSGI Web Server";
     homepage = "https://meinheld.org/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/meld3/default.nix b/pkgs/development/python-modules/meld3/default.nix
index 482fb76afee5..aff267111ebb 100644
--- a/pkgs/development/python-modules/meld3/default.nix
+++ b/pkgs/development/python-modules/meld3/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "HTML/XML templating engine used by supervisor";
     homepage = "https://github.com/supervisor/meld3";
     license = licenses.free;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/memory-profiler/default.nix b/pkgs/development/python-modules/memory-profiler/default.nix
index a23929a52be2..d8581b6bfa41 100644
--- a/pkgs/development/python-modules/memory-profiler/default.nix
+++ b/pkgs/development/python-modules/memory-profiler/default.nix
@@ -29,5 +29,6 @@ python.pkgs.buildPythonPackage rec {
     '';
     homepage = "https://pypi.python.org/pypi/memory_profiler";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mesonpep517/default.nix b/pkgs/development/python-modules/mesonpep517/default.nix
index 4256dbe6ece4..327d46e9a41d 100644
--- a/pkgs/development/python-modules/mesonpep517/default.nix
+++ b/pkgs/development/python-modules/mesonpep517/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     description = "Create pep517 compliant packages from the meson build system";
     homepage = "https://gitlab.com/thiblahute/mesonpep517";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mmpython/default.nix b/pkgs/development/python-modules/mmpython/default.nix
index 6a980c242e8f..279a6e67bd56 100644
--- a/pkgs/development/python-modules/mmpython/default.nix
+++ b/pkgs/development/python-modules/mmpython/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Media Meta Data retrieval framework";
     homepage = "https://sourceforge.net/projects/mmpython/";
     license = licenses.gpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mock-open/default.nix b/pkgs/development/python-modules/mock-open/default.nix
index 3cf1095b20ea..07003577a0f2 100644
--- a/pkgs/development/python-modules/mock-open/default.nix
+++ b/pkgs/development/python-modules/mock-open/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/nivbend/mock-open";
     description = "Better mock for file I/O";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/modestmaps/default.nix b/pkgs/development/python-modules/modestmaps/default.nix
index 24c4ef2b0bcd..d5e466ca2ba4 100644
--- a/pkgs/development/python-modules/modestmaps/default.nix
+++ b/pkgs/development/python-modules/modestmaps/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Library for building interactive maps";
     homepage = "http://modestmaps.com";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mongodict/default.nix b/pkgs/development/python-modules/mongodict/default.nix
index cb18f270726e..5c72c77827ed 100644
--- a/pkgs/development/python-modules/mongodict/default.nix
+++ b/pkgs/development/python-modules/mongodict/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "MongoDB-backed Python dict-like interface";
     homepage = "https://github.com/turicas/mongodict/";
     license = licenses.gpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/monotonic/default.nix b/pkgs/development/python-modules/monotonic/default.nix
index 46e8e0f35492..6c05b4074011 100644
--- a/pkgs/development/python-modules/monotonic/default.nix
+++ b/pkgs/development/python-modules/monotonic/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     description = "Implementation of time.monotonic() for Python 2 & < 3.3";
     homepage = "https://github.com/atdt/monotonic";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/moretools/default.nix b/pkgs/development/python-modules/moretools/default.nix
index 7787360d5835..adb1dd1123f4 100644
--- a/pkgs/development/python-modules/moretools/default.nix
+++ b/pkgs/development/python-modules/moretools/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://bitbucket.org/userzimmermann/python-moretools";
     license = licenses.gpl3Plus;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
index a49b2a8afcc4..8993cfcd295a 100644
--- a/pkgs/development/python-modules/mplfinance/default.nix
+++ b/pkgs/development/python-modules/mplfinance/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     description = "Matplotlib utilities for the visualization, and visual analysis, of financial data";
     homepage = "https://github.com/matplotlib/mplfinance";
     license = [ licenses.bsd3 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mplleaflet/default.nix b/pkgs/development/python-modules/mplleaflet/default.nix
index 76a37ffefe2c..b4caf85c5b88 100644
--- a/pkgs/development/python-modules/mplleaflet/default.nix
+++ b/pkgs/development/python-modules/mplleaflet/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Convert Matplotlib plots into Leaflet web maps";
     homepage = "https://github.com/jwass/mplleaflet";
     license = with lib.licenses; [ bsd3 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/multi-key-dict/default.nix b/pkgs/development/python-modules/multi-key-dict/default.nix
index 5cd962b70cf8..db1ad6f67a42 100644
--- a/pkgs/development/python-modules/multi-key-dict/default.nix
+++ b/pkgs/development/python-modules/multi-key-dict/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "multi_key_dict";
     homepage = "https://github.com/formiaczek/multi_key_dict";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/multipledispatch/default.nix b/pkgs/development/python-modules/multipledispatch/default.nix
index e3f20311123c..ccca9802dd0f 100644
--- a/pkgs/development/python-modules/multipledispatch/default.nix
+++ b/pkgs/development/python-modules/multipledispatch/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mrocklin/multipledispatch/";
     description = "Relatively sane approach to multiple dispatch in Python";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/munch/default.nix b/pkgs/development/python-modules/munch/default.nix
index db4cfa8b35b6..9a92f45e4479 100644
--- a/pkgs/development/python-modules/munch/default.nix
+++ b/pkgs/development/python-modules/munch/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Dot-accessible dictionary (a la JavaScript objects)";
     license = licenses.mit;
+    maintainers = [ ];
     homepage = "https://github.com/Infinidat/munch";
   };
 }
diff --git a/pkgs/development/python-modules/mwoauth/default.nix b/pkgs/development/python-modules/mwoauth/default.nix
index e592420111d6..7d0a26205bfa 100644
--- a/pkgs/development/python-modules/mwoauth/default.nix
+++ b/pkgs/development/python-modules/mwoauth/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
     description = "Python library to perform OAuth handshakes with a MediaWiki installation";
     homepage = "https://github.com/mediawiki-utilities/python-mwoauth";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nbclassic/default.nix b/pkgs/development/python-modules/nbclassic/default.nix
index 6ac18bef5937..581255fee943 100644
--- a/pkgs/development/python-modules/nbclassic/default.nix
+++ b/pkgs/development/python-modules/nbclassic/default.nix
@@ -54,5 +54,6 @@ buildPythonPackage rec {
     description = "Jupyter lab environment notebook server extension";
     homepage = "https://github.com/jupyter/nbclassic";
     license = with licenses; [ bsd3 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/networkx/default.nix b/pkgs/development/python-modules/networkx/default.nix
index 46ba43afb139..51dc4e149dae 100644
--- a/pkgs/development/python-modules/networkx/default.nix
+++ b/pkgs/development/python-modules/networkx/default.nix
@@ -75,5 +75,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/networkx/networkx";
     description = "Library for the creation, manipulation, and study of the structure, dynamics, and functions of complex networks";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nevow/default.nix b/pkgs/development/python-modules/nevow/default.nix
index 65350eb230b1..5244b02daa5e 100644
--- a/pkgs/development/python-modules/nevow/default.nix
+++ b/pkgs/development/python-modules/nevow/default.nix
@@ -46,5 +46,6 @@ buildPythonPackage rec {
     '';
     homepage = "https://github.com/twisted/nevow";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nidaqmx/default.nix b/pkgs/development/python-modules/nidaqmx/default.nix
index c7efc2f3fb12..97d208c40cee 100644
--- a/pkgs/development/python-modules/nidaqmx/default.nix
+++ b/pkgs/development/python-modules/nidaqmx/default.nix
@@ -50,5 +50,6 @@ buildPythonPackage rec {
   meta = {
     description = "API for interacting with the NI-DAQmx driver";
     license = [ lib.licenses.mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
index 87cd5e896100..91bbc4a23eb6 100644
--- a/pkgs/development/python-modules/nilearn/default.nix
+++ b/pkgs/development/python-modules/nilearn/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage rec {
     description = "Module for statistical learning on neuroimaging data";
     changelog = "https://github.com/nilearn/nilearn/releases/tag/${version}";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nine/default.nix b/pkgs/development/python-modules/nine/default.nix
index 70caf70ca065..b074562813d4 100644
--- a/pkgs/development/python-modules/nine/default.nix
+++ b/pkgs/development/python-modules/nine/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Let's write Python 3 right now!";
     homepage = "https://github.com/nandoflorestan/nine";
     license = licenses.free;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nipy/default.nix b/pkgs/development/python-modules/nipy/default.nix
index e245aafa0791..eadabda5a019 100644
--- a/pkgs/development/python-modules/nipy/default.nix
+++ b/pkgs/development/python-modules/nipy/default.nix
@@ -70,5 +70,6 @@ buildPythonPackage rec {
     description = "Software for structural and functional neuroimaging analysis";
     downloadPage = "https://github.com/nipy/nipy";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ntplib/default.nix b/pkgs/development/python-modules/ntplib/default.nix
index 9c388e0437d3..df745e38558a 100644
--- a/pkgs/development/python-modules/ntplib/default.nix
+++ b/pkgs/development/python-modules/ntplib/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Python NTP library";
     homepage = "http://code.google.com/p/ntplib/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 45e7fa77eb03..1cf7df13b5d9 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -48,6 +48,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python compiler with full language support and CPython compatibility";
     license = licenses.asl20;
+    maintainers = [ ];
     homepage = "https://nuitka.net/";
   };
 }
diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 18bd264c5d76..be7904dacc43 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -170,6 +170,7 @@ buildPythonPackage rec {
     description = "Compiling Python code using LLVM";
     homepage = "https://numba.pydata.org/";
     license = licenses.bsd2;
+    maintainers = [ ];
     mainProgram = "numba";
   };
 }
diff --git a/pkgs/development/python-modules/numpy/1.nix b/pkgs/development/python-modules/numpy/1.nix
index 2bd7a44903fa..3416168948f6 100644
--- a/pkgs/development/python-modules/numpy/1.nix
+++ b/pkgs/development/python-modules/numpy/1.nix
@@ -202,5 +202,6 @@ buildPythonPackage rec {
     mainProgram = "f2py";
     homepage = "https://numpy.org/";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/numpydoc/default.nix b/pkgs/development/python-modules/numpydoc/default.nix
index d651c5f4fd01..bd77341483d2 100644
--- a/pkgs/development/python-modules/numpydoc/default.nix
+++ b/pkgs/development/python-modules/numpydoc/default.nix
@@ -58,5 +58,6 @@ buildPythonPackage rec {
     mainProgram = "validate-docstrings";
     homepage = "https://github.com/numpy/numpydoc";
     license = lib.licenses.free;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/oauth/default.nix b/pkgs/development/python-modules/oauth/default.nix
index 3510461dba3c..745690f8e595 100644
--- a/pkgs/development/python-modules/oauth/default.nix
+++ b/pkgs/development/python-modules/oauth/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     homepage = "https://code.google.com/archive/p/oauth/";
     description = "Library for OAuth version 1.0a";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/oauth2client/default.nix b/pkgs/development/python-modules/oauth2client/default.nix
index 895c988381e9..3cb65fa37f6f 100644
--- a/pkgs/development/python-modules/oauth2client/default.nix
+++ b/pkgs/development/python-modules/oauth2client/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     description = "Client library for OAuth 2.0";
     homepage = "https://github.com/google/oauth2client/";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/odfpy/default.nix b/pkgs/development/python-modules/odfpy/default.nix
index 9d063ebe463a..3c922142dacd 100644
--- a/pkgs/development/python-modules/odfpy/default.nix
+++ b/pkgs/development/python-modules/odfpy/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Python API and tools to manipulate OpenDocument files";
     homepage = "https://github.com/eea/odfpy";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/offtrac/default.nix b/pkgs/development/python-modules/offtrac/default.nix
index 268346ce38d3..f99b23fb18ff 100644
--- a/pkgs/development/python-modules/offtrac/default.nix
+++ b/pkgs/development/python-modules/offtrac/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     homepage = "http://fedorahosted.org/offtrac";
     description = "Trac xmlrpc library";
     license = licenses.gpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ofxclient/default.nix b/pkgs/development/python-modules/ofxclient/default.nix
index f763c6f23294..15263029a76b 100644
--- a/pkgs/development/python-modules/ofxclient/default.nix
+++ b/pkgs/development/python-modules/ofxclient/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     description = "OFX client for dowloading transactions from banks";
     mainProgram = "ofxclient";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ofxparse/default.nix b/pkgs/development/python-modules/ofxparse/default.nix
index 6d1da80a8c04..15c09e180c24 100644
--- a/pkgs/development/python-modules/ofxparse/default.nix
+++ b/pkgs/development/python-modules/ofxparse/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     homepage = "http://sites.google.com/site/ofxparse";
     description = "Tools for working with the OFX (Open Financial Exchange) file format";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ofxtools/default.nix b/pkgs/development/python-modules/ofxtools/default.nix
index cbf5d5e3c0b2..9e0d4e340cd0 100644
--- a/pkgs/development/python-modules/ofxtools/default.nix
+++ b/pkgs/development/python-modules/ofxtools/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     description = "Library for working with Open Financial Exchange (OFX) formatted data used by financial institutions";
     mainProgram = "ofxget";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
index 94cc0b881351..6c894c191f35 100644
--- a/pkgs/development/python-modules/onnxconverter-common/default.nix
+++ b/pkgs/development/python-modules/onnxconverter-common/default.nix
@@ -51,5 +51,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/microsoft/onnxconverter-common";
     changelog = "https://github.com/microsoft/onnxconverter-common/releases/tag/v${version}";
     license = with lib.licenses; [ mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/openant/default.nix b/pkgs/development/python-modules/openant/default.nix
index 34ccb51cd7d0..e8ed492b4bca 100644
--- a/pkgs/development/python-modules/openant/default.nix
+++ b/pkgs/development/python-modules/openant/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     description = "ANT and ANT-FS Python Library";
     mainProgram = "openant";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
index 54c7d5fc19b9..536fa9c07298 100644
--- a/pkgs/development/python-modules/openapi-spec-validator/default.nix
+++ b/pkgs/development/python-modules/openapi-spec-validator/default.nix
@@ -66,5 +66,6 @@ buildPythonPackage rec {
     mainProgram = "openapi-spec-validator";
     homepage = "https://github.com/p1c2u/openapi-spec-validator";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/opentelemetry-exporter-prometheus/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-prometheus/default.nix
index 36b4b4cb5449..dca06dcf49b2 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-prometheus/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-prometheus/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage {
   meta = opentelemetry-api.meta // {
     homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/exporter/opentelemetry-exporter-prometheus";
     description = "Prometheus Metric Exporter for OpenTelemetry";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions/default.nix
index ab2db17a4218..9ba9c9bda918 100644
--- a/pkgs/development/python-modules/opentelemetry-semantic-conventions/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-semantic-conventions/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage {
   meta = opentelemetry-api.meta // {
     homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/opentelemetry-semantic-conventions";
     description = "OpenTelemetry Semantic Conventions";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/opentelemetry-test-utils/default.nix b/pkgs/development/python-modules/opentelemetry-test-utils/default.nix
index 24ee1af9e91a..13eaf44f9216 100644
--- a/pkgs/development/python-modules/opentelemetry-test-utils/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-test-utils/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage {
   meta = opentelemetry-api.meta // {
     homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/tests/opentelemetry-test-utils";
     description = "Test utilities for OpenTelemetry unit tests";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/oset/default.nix b/pkgs/development/python-modules/oset/default.nix
index e1c79446e397..6addc3fd946f 100644
--- a/pkgs/development/python-modules/oset/default.nix
+++ b/pkgs/development/python-modules/oset/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Ordered set";
     license = licenses.psfl;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pamela/default.nix b/pkgs/development/python-modules/pamela/default.nix
index 5f02936d9252..234afb612a11 100644
--- a/pkgs/development/python-modules/pamela/default.nix
+++ b/pkgs/development/python-modules/pamela/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "PAM interface using ctypes";
     homepage = "https://github.com/minrk/pamela";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pandocfilters/default.nix b/pkgs/development/python-modules/pandocfilters/default.nix
index 876637cdfe51..f3a5bce0938a 100644
--- a/pkgs/development/python-modules/pandocfilters/default.nix
+++ b/pkgs/development/python-modules/pandocfilters/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Python module for writing pandoc filters, with a collection of examples";
     homepage = "https://github.com/jgm/pandocfilters";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/parso/default.nix b/pkgs/development/python-modules/parso/default.nix
index e39173147e7d..f89009f23d39 100644
--- a/pkgs/development/python-modules/parso/default.nix
+++ b/pkgs/development/python-modules/parso/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "https://parso.readthedocs.io/en/latest/";
     changelog = "https://github.com/davidhalter/parso/blob/master/CHANGELOG.rst";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/partd/default.nix b/pkgs/development/python-modules/partd/default.nix
index ac75974739b2..1c675df36edb 100644
--- a/pkgs/development/python-modules/partd/default.nix
+++ b/pkgs/development/python-modules/partd/default.nix
@@ -65,6 +65,7 @@ buildPythonPackage rec {
   meta = {
     description = "Appendable key-value storage";
     license = with lib.licenses; [ bsd3 ];
+    maintainers = [ ];
     homepage = "https://github.com/dask/partd/";
   };
 }
diff --git a/pkgs/development/python-modules/pdfkit/default.nix b/pkgs/development/python-modules/pdfkit/default.nix
index 2ed46f02c65d..90aea6e3a47a 100644
--- a/pkgs/development/python-modules/pdfkit/default.nix
+++ b/pkgs/development/python-modules/pdfkit/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     homepage = "https://pypi.python.org/pypi/pdfkit";
     description = "Wkhtmltopdf python wrapper to convert html to pdf using the webkit rendering engine and qt";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pep517/default.nix b/pkgs/development/python-modules/pep517/default.nix
index db633e8d6d36..55a9289182bf 100644
--- a/pkgs/development/python-modules/pep517/default.nix
+++ b/pkgs/development/python-modules/pep517/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage rec {
   meta = {
     description = "Wrappers to build Python packages using PEP 517 hooks";
     license = lib.licenses.mit;
+    maintainers = [ ];
     homepage = "https://github.com/pypa/pep517";
   };
 }
diff --git a/pkgs/development/python-modules/pexif/default.nix b/pkgs/development/python-modules/pexif/default.nix
index 9b2f9e16ead9..ae5e6d5e034e 100644
--- a/pkgs/development/python-modules/pexif/default.nix
+++ b/pkgs/development/python-modules/pexif/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Module for editing JPEG EXIF data";
     homepage = "http://www.benno.id.au/code/pexif/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pgpdump/default.nix b/pkgs/development/python-modules/pgpdump/default.nix
index 832b2e46c960..2afa056bf6ac 100644
--- a/pkgs/development/python-modules/pgpdump/default.nix
+++ b/pkgs/development/python-modules/pgpdump/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Python library for parsing PGP packets";
     homepage = "https://github.com/toofishes/python-pgpdump";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pickleshare/default.nix b/pkgs/development/python-modules/pickleshare/default.nix
index be52d4d0e4f1..9e98ae2cdcab 100644
--- a/pkgs/development/python-modules/pickleshare/default.nix
+++ b/pkgs/development/python-modules/pickleshare/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Tiny 'shelve'-like database with concurrency support";
     homepage = "https://github.com/vivainio/pickleshare";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pid/default.nix b/pkgs/development/python-modules/pid/default.nix
index b0bb834a302f..272510d6cd27 100644
--- a/pkgs/development/python-modules/pid/default.nix
+++ b/pkgs/development/python-modules/pid/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "Pidfile featuring stale detection and file-locking";
     homepage = "https://github.com/trbs/pid/";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pika-pool/default.nix b/pkgs/development/python-modules/pika-pool/default.nix
index 1a458de4076a..36552d7cc03a 100644
--- a/pkgs/development/python-modules/pika-pool/default.nix
+++ b/pkgs/development/python-modules/pika-pool/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/bninja/pika-pool";
     license = licenses.bsdOriginal;
+    maintainers = [ ];
     description = "Pools for pikas";
   };
 }
diff --git a/pkgs/development/python-modules/pillowfight/default.nix b/pkgs/development/python-modules/pillowfight/default.nix
index e4536867e074..ee0d10f9d9d1 100644
--- a/pkgs/development/python-modules/pillowfight/default.nix
+++ b/pkgs/development/python-modules/pillowfight/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Eases the transition from PIL to Pillow for Python packages";
     homepage = "https://github.com/beanbaginc/pillowfight";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 058970320f90..e2ab52b65aa5 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -113,6 +113,7 @@ let self = buildPythonPackage rec {
   meta = {
     description = "PyPA recommended tool for installing Python packages";
     license = with lib.licenses; [ mit ];
+    maintainers = [ ];
     homepage = "https://pip.pypa.io/";
     changelog = "https://pip.pypa.io/en/stable/news/#v${lib.replaceStrings [ "." ] [ "-" ] version}";
   };
diff --git a/pkgs/development/python-modules/pipetools/default.nix b/pkgs/development/python-modules/pipetools/default.nix
index 8ef8830494e1..1f1ab83b996e 100644
--- a/pkgs/development/python-modules/pipetools/default.nix
+++ b/pkgs/development/python-modules/pipetools/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Library that enables function composition similar to using Unix pipes";
     homepage = "https://0101.github.io/pipetools/";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pkuseg/default.nix b/pkgs/development/python-modules/pkuseg/default.nix
index 5afc1ceeb89c..ab4aec20868d 100644
--- a/pkgs/development/python-modules/pkuseg/default.nix
+++ b/pkgs/development/python-modules/pkuseg/default.nix
@@ -34,5 +34,6 @@ buildPythonPackage rec {
     description = "Toolkit for multi-domain Chinese word segmentation";
     homepage = "https://github.com/lancopku/pkuseg-python";
     license = licenses.unfree;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/plaster/default.nix b/pkgs/development/python-modules/plaster/default.nix
index 3585d4a7721b..2841d222783c 100644
--- a/pkgs/development/python-modules/plaster/default.nix
+++ b/pkgs/development/python-modules/plaster/default.nix
@@ -23,4 +23,8 @@ buildPythonPackage rec {
     pytest
     pytest-cov
   ];
+
+  meta = {
+    maintainers = [ ];
+  };
 }
diff --git a/pkgs/development/python-modules/plone-testing/default.nix b/pkgs/development/python-modules/plone-testing/default.nix
index daa68e31afa1..8e9e988d1dd6 100644
--- a/pkgs/development/python-modules/plone-testing/default.nix
+++ b/pkgs/development/python-modules/plone-testing/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     description = "Testing infrastructure for Zope and Plone projects";
     homepage = "https://github.com/plone/plone.testing";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pluginbase/default.nix b/pkgs/development/python-modules/pluginbase/default.nix
index cc330ac93f9b..bcc6e4849168 100644
--- a/pkgs/development/python-modules/pluginbase/default.nix
+++ b/pkgs/development/python-modules/pluginbase/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/mitsuhiko/pluginbase";
     description = "Support library for building plugins sytems in Python";
     license = licenses.bsd3;
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/python-modules/ply/default.nix b/pkgs/development/python-modules/ply/default.nix
index e4a4118bb53f..cdfba9faab4c 100644
--- a/pkgs/development/python-modules/ply/default.nix
+++ b/pkgs/development/python-modules/ply/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
       not a large parsing framework or a component of some larger system.
     '';
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/plyvel/default.nix b/pkgs/development/python-modules/plyvel/default.nix
index 5e7874057258..4c97968271b2 100644
--- a/pkgs/development/python-modules/plyvel/default.nix
+++ b/pkgs/development/python-modules/plyvel/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     platforms = platforms.unix;
     homepage = "https://github.com/wbolster/plyvel";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
index f95fb719212f..39a6da7c02e9 100644
--- a/pkgs/development/python-modules/podcats/default.nix
+++ b/pkgs/development/python-modules/podcats/default.nix
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     mainProgram = "podcats";
     homepage = "https://github.com/jakubroztocil/podcats";
     license = lib.licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/polib/default.nix b/pkgs/development/python-modules/polib/default.nix
index c4f4726c5e89..b7a322d153c5 100644
--- a/pkgs/development/python-modules/polib/default.nix
+++ b/pkgs/development/python-modules/polib/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Library to manipulate gettext files (po and mo files)";
     homepage = "https://bitbucket.org/izi/polib/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/portend/default.nix b/pkgs/development/python-modules/portend/default.nix
index 35bf5d1a8be5..3ef04eef1c45 100644
--- a/pkgs/development/python-modules/portend/default.nix
+++ b/pkgs/development/python-modules/portend/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "Monitor TCP ports for bound or unbound states";
     homepage = "https://github.com/jaraco/portend";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/power/default.nix b/pkgs/development/python-modules/power/default.nix
index 708f3e40a222..a35204686416 100644
--- a/pkgs/development/python-modules/power/default.nix
+++ b/pkgs/development/python-modules/power/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Cross-platform system power status information";
     homepage = "https://github.com/Kentzo/Power";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
index 76bab717715f..8a9b69518712 100644
--- a/pkgs/development/python-modules/powerline/default.nix
+++ b/pkgs/development/python-modules/powerline/default.nix
@@ -53,5 +53,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/powerline/powerline";
     description = "Ultimate statusline/prompt utility";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/poyo/default.nix b/pkgs/development/python-modules/poyo/default.nix
index 6b18f11fd5ca..67dd6c28456e 100644
--- a/pkgs/development/python-modules/poyo/default.nix
+++ b/pkgs/development/python-modules/poyo/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/hackebrot/poyo";
     description = "Lightweight YAML Parser for Python";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/process-tests/default.nix b/pkgs/development/python-modules/process-tests/default.nix
index 3f557c8de242..a1a0b1566694 100644
--- a/pkgs/development/python-modules/process-tests/default.nix
+++ b/pkgs/development/python-modules/process-tests/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     description = "Tools for testing processes";
     license = licenses.bsd2;
     homepage = "https://github.com/ionelmc/python-process-tests";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/proglog/default.nix b/pkgs/development/python-modules/proglog/default.nix
index ebb674d14bda..435b905847f2 100644
--- a/pkgs/development/python-modules/proglog/default.nix
+++ b/pkgs/development/python-modules/proglog/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Logs and progress bars manager for Python";
     homepage = "https://github.com/Edinburgh-Genome-Foundry/Proglog";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ptest/default.nix b/pkgs/development/python-modules/ptest/default.nix
index a9772dcb2654..673ce22b90f3 100644
--- a/pkgs/development/python-modules/ptest/default.nix
+++ b/pkgs/development/python-modules/ptest/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "Test classes and test cases using decorators, execute test cases by command line, and get clear reports";
     homepage = "https://pypi.python.org/pypi/ptest";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pushbullet-py/default.nix b/pkgs/development/python-modules/pushbullet-py/default.nix
index 0b986dff6636..ad8bac73b862 100644
--- a/pkgs/development/python-modules/pushbullet-py/default.nix
+++ b/pkgs/development/python-modules/pushbullet-py/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage rec {
     description = "Simple python client for pushbullet.com";
     homepage = "https://github.com/randomchars/pushbullet.py";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pweave/default.nix b/pkgs/development/python-modules/pweave/default.nix
index b5721e278269..1c43f0f24298 100644
--- a/pkgs/development/python-modules/pweave/default.nix
+++ b/pkgs/development/python-modules/pweave/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage rec {
     description = "Scientific reports with embedded python computations with reST, LaTeX or markdown";
     homepage = "https://mpastell.com/pweave/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/py-stringmatching/default.nix b/pkgs/development/python-modules/py-stringmatching/default.nix
index fd6a265b87e5..ed6784180ed4 100644
--- a/pkgs/development/python-modules/py-stringmatching/default.nix
+++ b/pkgs/development/python-modules/py-stringmatching/default.nix
@@ -41,5 +41,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/anhaidgroup/py_stringmatching";
     changelog = "https://github.com/anhaidgroup/py_stringmatching/blob/v${version}/CHANGES.txt";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/py/default.nix b/pkgs/development/python-modules/py/default.nix
index 7cfe0a7e05b7..76090c0a9cfc 100644
--- a/pkgs/development/python-modules/py/default.nix
+++ b/pkgs/development/python-modules/py/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     description = "Library with cross-python path, ini-parsing, io, code, log facilities";
     homepage = "https://py.readthedocs.io/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/py3dns/default.nix b/pkgs/development/python-modules/py3dns/default.nix
index 14ad16771655..353b255d00a1 100644
--- a/pkgs/development/python-modules/py3dns/default.nix
+++ b/pkgs/development/python-modules/py3dns/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Python 3 DNS library";
     homepage = "https://launchpad.net/py3dns";
     license = licenses.psfl;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyaes/default.nix b/pkgs/development/python-modules/pyaes/default.nix
index e38123f54e24..edd55e24ca41 100644
--- a/pkgs/development/python-modules/pyaes/default.nix
+++ b/pkgs/development/python-modules/pyaes/default.nix
@@ -17,6 +17,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pure-Python AES";
     license = lib.licenses.mit;
+    maintainers = [ ];
     homepage = "https://github.com/ricmoo/pyaes";
   };
 }
diff --git a/pkgs/development/python-modules/pyalgotrade/default.nix b/pkgs/development/python-modules/pyalgotrade/default.nix
index d463972524f3..8cce8956d571 100644
--- a/pkgs/development/python-modules/pyalgotrade/default.nix
+++ b/pkgs/development/python-modules/pyalgotrade/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     description = "Python Algorithmic Trading";
     homepage = "http://gbeced.github.io/pyalgotrade/";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyaudio/default.nix b/pkgs/development/python-modules/pyaudio/default.nix
index d6d2749d6034..41a74391410e 100644
--- a/pkgs/development/python-modules/pyaudio/default.nix
+++ b/pkgs/development/python-modules/pyaudio/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Python bindings for PortAudio";
     homepage = "https://people.csail.mit.edu/hubert/pyaudio/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pybtex-docutils/default.nix b/pkgs/development/python-modules/pybtex-docutils/default.nix
index e1651297a77c..b248a80a3feb 100644
--- a/pkgs/development/python-modules/pybtex-docutils/default.nix
+++ b/pkgs/development/python-modules/pybtex-docutils/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     description = "Docutils backend for pybtex";
     homepage = "https://github.com/mcmtroffaes/pybtex-docutils";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pybtex/default.nix b/pkgs/development/python-modules/pybtex/default.nix
index 94df8e4f62bb..27613d2ffe03 100644
--- a/pkgs/development/python-modules/pybtex/default.nix
+++ b/pkgs/development/python-modules/pybtex/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "https://pybtex.org/";
     description = "BibTeX-compatible bibliography processor written in Python";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index 4f4859e007c3..cfa373000006 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage rec {
       lgpl21Only
       mpl11
     ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
diff --git a/pkgs/development/python-modules/pycategories/infix.nix b/pkgs/development/python-modules/pycategories/infix.nix
index e3c09476b401..9bf823a8213a 100644
--- a/pkgs/development/python-modules/pycategories/infix.nix
+++ b/pkgs/development/python-modules/pycategories/infix.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/borntyping/python-infix";
     description = "Decorator that allows functions to be used as infix functions";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pychart/default.nix b/pkgs/development/python-modules/pychart/default.nix
index c6fa67c0912e..b62c0b48dd20 100644
--- a/pkgs/development/python-modules/pychart/default.nix
+++ b/pkgs/development/python-modules/pychart/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Library for creating high quality encapsulated Postscript, PDF, PNG, or SVG charts";
     homepage = "https://pypi.python.org/pypi/PyChart";
     license = licenses.gpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pycosat/default.nix b/pkgs/development/python-modules/pycosat/default.nix
index 4b633d197db1..2f3e90fd8db0 100644
--- a/pkgs/development/python-modules/pycosat/default.nix
+++ b/pkgs/development/python-modules/pycosat/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
     description = "Bindings to picosat SAT solver";
     homepage = "https://github.com/ContinuumIO/pycosat";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pycrypto/default.nix b/pkgs/development/python-modules/pycrypto/default.nix
index 72000acad17e..e0ee1f33816c 100644
--- a/pkgs/development/python-modules/pycrypto/default.nix
+++ b/pkgs/development/python-modules/pycrypto/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     homepage = "https://www.pycrypto.org/";
     description = "Drop-in replacement for pycrypto using pycryptodome";
     platforms = pycryptodome.meta.platforms;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pycups/default.nix b/pkgs/development/python-modules/pycups/default.nix
index 8a89193a64eb..31f2d5ed1592 100644
--- a/pkgs/development/python-modules/pycups/default.nix
+++ b/pkgs/development/python-modules/pycups/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     description = "Python bindings for libcups";
     homepage = "http://cyberelk.net/tim/software/pycups/";
     license = with licenses; [ gpl2Plus ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pydenticon/default.nix b/pkgs/development/python-modules/pydenticon/default.nix
index 91fd500cbaca..232865fce2fb 100644
--- a/pkgs/development/python-modules/pydenticon/default.nix
+++ b/pkgs/development/python-modules/pydenticon/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/azaghal/pydenticon";
     description = "Library for generating identicons. Port of Sigil (https://github.com/cupcake/sigil) with enhancements";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pydispatcher/default.nix b/pkgs/development/python-modules/pydispatcher/default.nix
index 7094534c1563..8b74e5b16f2a 100644
--- a/pkgs/development/python-modules/pydispatcher/default.nix
+++ b/pkgs/development/python-modules/pydispatcher/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     homepage = "https://pydispatcher.sourceforge.net/";
     description = "Signal-registration and routing infrastructure for use in multiple contexts";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyechonest/default.nix b/pkgs/development/python-modules/pyechonest/default.nix
index c1a8766528d9..68cd5eb6b142 100644
--- a/pkgs/development/python-modules/pyechonest/default.nix
+++ b/pkgs/development/python-modules/pyechonest/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Tap into The Echo Nest's Musical Brain for the best music search, information, recommendations and remix tools on the web";
     homepage = "https://github.com/echonest/pyechonest";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyemd/default.nix b/pkgs/development/python-modules/pyemd/default.nix
index 16d5cde88691..041931721ef4 100644
--- a/pkgs/development/python-modules/pyemd/default.nix
+++ b/pkgs/development/python-modules/pyemd/default.nix
@@ -44,5 +44,6 @@ buildPythonPackage rec {
     description = "Python wrapper for Ofir Pele and Michael Werman's implementation of the Earth Mover's Distance";
     homepage = "https://github.com/wmayner/pyemd";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyenchant/default.nix b/pkgs/development/python-modules/pyenchant/default.nix
index d7661d9b24a0..d8ac31b86a16 100644
--- a/pkgs/development/python-modules/pyenchant/default.nix
+++ b/pkgs/development/python-modules/pyenchant/default.nix
@@ -44,5 +44,6 @@ buildPythonPackage rec {
     description = "pyenchant: Python bindings for the Enchant spellchecker";
     homepage = "https://github.com/pyenchant/pyenchant";
     license = licenses.lgpl21;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyfantom/default.nix b/pkgs/development/python-modules/pyfantom/default.nix
index 901a2be7484f..fb5daa11ee89 100644
--- a/pkgs/development/python-modules/pyfantom/default.nix
+++ b/pkgs/development/python-modules/pyfantom/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage {
     homepage = "https://pyfantom.ni.fr.eu.org/";
     description = "Wrapper for the LEGO Mindstorms Fantom Driver";
     license = licenses.gpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyfribidi/default.nix b/pkgs/development/python-modules/pyfribidi/default.nix
index 59aef896beee..16013c2cd68c 100644
--- a/pkgs/development/python-modules/pyfribidi/default.nix
+++ b/pkgs/development/python-modules/pyfribidi/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Simple wrapper around fribidi";
     homepage = "https://github.com/pediapress/pyfribidi";
     license = licenses.gpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyftgl/default.nix b/pkgs/development/python-modules/pyftgl/default.nix
index 4dd6aa9b6dd6..ecd2d7cce467 100644
--- a/pkgs/development/python-modules/pyftgl/default.nix
+++ b/pkgs/development/python-modules/pyftgl/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python bindings for FTGL (FreeType for OpenGL)";
     license = licenses.gpl2Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 663d6db5fb4d..9ef5880f7212 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -110,6 +110,7 @@ buildPythonPackage rec {
     homepage = "http://www.pyglet.org/";
     description = "Cross-platform windowing and multimedia library";
     license = licenses.bsd3;
+    maintainers = [ ];
     inherit (mesa.meta) platforms;
   };
 }
diff --git a/pkgs/development/python-modules/pygments-markdown-lexer/default.nix b/pkgs/development/python-modules/pygments-markdown-lexer/default.nix
index dd454bc4e807..d9d8f6c9d21e 100644
--- a/pkgs/development/python-modules/pygments-markdown-lexer/default.nix
+++ b/pkgs/development/python-modules/pygments-markdown-lexer/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jhermann/pygments-markdown-lexer";
     description = "Pygments Markdown Lexer – A Markdown lexer for Pygments to highlight Markdown code snippets";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pygreat/default.nix b/pkgs/development/python-modules/pygreat/default.nix
index 6f66c9eb5dc7..768982ef8c70 100644
--- a/pkgs/development/python-modules/pygreat/default.nix
+++ b/pkgs/development/python-modules/pygreat/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage {
     description = "Python library for talking with libGreat devices";
     homepage = "https://greatscottgadgets.com/greatfet/";
     license = with licenses; [ bsd3 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pygtail/default.nix b/pkgs/development/python-modules/pygtail/default.nix
index a2d4a41c80ae..a4bde7332c76 100644
--- a/pkgs/development/python-modules/pygtail/default.nix
+++ b/pkgs/development/python-modules/pygtail/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
     description = "Library for reading log file lines that have not been read";
     mainProgram = "pygtail";
     license = licenses.gpl2Plus;
+    maintainers = [ ];
     homepage = "https://github.com/bgreenlee/pygtail";
   };
 }
diff --git a/pkgs/development/python-modules/pyicu/default.nix b/pkgs/development/python-modules/pyicu/default.nix
index 8dd0fb09c740..aafd982b7f87 100644
--- a/pkgs/development/python-modules/pyicu/default.nix
+++ b/pkgs/development/python-modules/pyicu/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "Python extension wrapping the ICU C++ API";
     changelog = "https://gitlab.pyicu.org/main/pyicu/-/raw/v${version}/CHANGES";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyinotify/default.nix b/pkgs/development/python-modules/pyinotify/default.nix
index 8232ab456719..4399564e9745 100644
--- a/pkgs/development/python-modules/pyinotify/default.nix
+++ b/pkgs/development/python-modules/pyinotify/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/seb-m/pyinotify/wiki";
     description = "Monitor filesystems events on Linux platforms with inotify";
     license = licenses.mit;
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/pyinputevent/default.nix b/pkgs/development/python-modules/pyinputevent/default.nix
index a0e85755b8e7..c52ab0630dfa 100644
--- a/pkgs/development/python-modules/pyinputevent/default.nix
+++ b/pkgs/development/python-modules/pyinputevent/default.nix
@@ -20,6 +20,7 @@ buildPythonPackage {
     homepage = "https://github.com/ntzrmtthihu777/pyinputevent";
     description = "Python interface to the Input Subsystem's input_event and uinput";
     license = licenses.bsd3;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/pyjwkest/default.nix b/pkgs/development/python-modules/pyjwkest/default.nix
index 4663752311d1..dbddd24bc172 100644
--- a/pkgs/development/python-modules/pyjwkest/default.nix
+++ b/pkgs/development/python-modules/pyjwkest/default.nix
@@ -32,4 +32,8 @@ buildPythonPackage rec {
     requests
     six
   ];
+
+  meta = {
+    maintainers = [ ];
+  };
 }
diff --git a/pkgs/development/python-modules/pylibacl/default.nix b/pkgs/development/python-modules/pylibacl/default.nix
index 9438cb9102b9..70d5bacbb839 100644
--- a/pkgs/development/python-modules/pylibacl/default.nix
+++ b/pkgs/development/python-modules/pylibacl/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
   meta = {
     description = "Python extension module for POSIX ACLs, it can be used to query, list, add, and remove ACLs from files and directories under operating systems that support them";
     license = lib.licenses.lgpl21Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pylibconfig2/default.nix b/pkgs/development/python-modules/pylibconfig2/default.nix
index 608bb4da583f..9f0ffb951ee4 100644
--- a/pkgs/development/python-modules/pylibconfig2/default.nix
+++ b/pkgs/development/python-modules/pylibconfig2/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/heinzK1X/pylibconfig2";
     description = "Pure python library for libconfig syntax";
     license = licenses.gpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyliblo/default.nix b/pkgs/development/python-modules/pyliblo/default.nix
index 7caead892995..cbf4f7e77158 100644
--- a/pkgs/development/python-modules/pyliblo/default.nix
+++ b/pkgs/development/python-modules/pyliblo/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     homepage = "https://das.nasophon.de/pyliblo/";
     description = "Python wrapper for the liblo OSC library";
     license = licenses.lgpl21Only;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pymacaroons/default.nix b/pkgs/development/python-modules/pymacaroons/default.nix
index 3abfa6431e06..41893f529d70 100644
--- a/pkgs/development/python-modules/pymacaroons/default.nix
+++ b/pkgs/development/python-modules/pymacaroons/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Macaroon library for Python";
     homepage = "https://github.com/ecordell/pymacaroons";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
index b75c7e8b5af1..3853ee1078e3 100644
--- a/pkgs/development/python-modules/pympler/default.nix
+++ b/pkgs/development/python-modules/pympler/default.nix
@@ -56,5 +56,6 @@ buildPythonPackage rec {
     description = "Tool to measure, monitor and analyze memory behavior";
     homepage = "https://pythonhosted.org/Pympler/";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pymvglive/default.nix b/pkgs/development/python-modules/pymvglive/default.nix
index acd4676499a8..9b17b4fbcb0f 100644
--- a/pkgs/development/python-modules/pymvglive/default.nix
+++ b/pkgs/development/python-modules/pymvglive/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     description = "get live-data from mvg-live.de";
     homepage = "https://github.com/pc-coholic/PyMVGLive";
     license = licenses.free;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pymysqlsa/default.nix b/pkgs/development/python-modules/pymysqlsa/default.nix
index 9d1609d506ca..a59acd14f315 100644
--- a/pkgs/development/python-modules/pymysqlsa/default.nix
+++ b/pkgs/development/python-modules/pymysqlsa/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "PyMySQL dialect for SQL Alchemy";
     homepage = "https://pypi.python.org/pypi/pymysql_sa";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pynac/default.nix b/pkgs/development/python-modules/pynac/default.nix
index 0a5e1257a94c..26f586a27f78 100644
--- a/pkgs/development/python-modules/pynac/default.nix
+++ b/pkgs/development/python-modules/pynac/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage {
     homepage = "https://github.com/se-esss-litterbox/Pynac";
     description = "Python wrapper around the Dynac charged particle simulator";
     license = licenses.gpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pynamecheap/default.nix b/pkgs/development/python-modules/pynamecheap/default.nix
index adf63d29af72..22416a62055d 100644
--- a/pkgs/development/python-modules/pynamecheap/default.nix
+++ b/pkgs/development/python-modules/pynamecheap/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Namecheap API client in Python";
     homepage = "https://github.com/Bemmu/PyNamecheap";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pynest2d/default.nix b/pkgs/development/python-modules/pynest2d/default.nix
index 87cbebb03d7f..b03b28713630 100644
--- a/pkgs/development/python-modules/pynest2d/default.nix
+++ b/pkgs/development/python-modules/pynest2d/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
     description = "Python bindings for libnest2d";
     homepage = "https://github.com/Ultimaker/pynest2d";
     license = licenses.lgpl3;
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index a4c4b1cbf21d..89d1317760c9 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -81,6 +81,7 @@ buildPythonPackage rec {
       liberal BSD-style Open-Source license.
     '';
     license = licenses.bsd3;
+    maintainers = [ ];
     inherit (mesa.meta) platforms;
   };
 }
diff --git a/pkgs/development/python-modules/pypeg2/default.nix b/pkgs/development/python-modules/pypeg2/default.nix
index 3074eb61522d..3a4dc7ff9bce 100644
--- a/pkgs/development/python-modules/pypeg2/default.nix
+++ b/pkgs/development/python-modules/pypeg2/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "PEG parser interpreter in Python";
     homepage = "http://fdik.org/pyPEG";
     license = licenses.gpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
index b8464e1852bb..2bc5bab75095 100644
--- a/pkgs/development/python-modules/pyphen/default.nix
+++ b/pkgs/development/python-modules/pyphen/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
       lgpl21
       mpl20
     ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyplatec/default.nix b/pkgs/development/python-modules/pyplatec/default.nix
index 486b980bd4cb..66dcf60ed8f8 100644
--- a/pkgs/development/python-modules/pyplatec/default.nix
+++ b/pkgs/development/python-modules/pyplatec/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "Library to simulate plate tectonics with Python bindings";
     homepage = "https://github.com/Mindwerks/plate-tectonics";
     license = licenses.lgpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyproject-metadata/default.nix b/pkgs/development/python-modules/pyproject-metadata/default.nix
index 1a51a0b8f8cd..e202b0659097 100644
--- a/pkgs/development/python-modules/pyproject-metadata/default.nix
+++ b/pkgs/development/python-modules/pyproject-metadata/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/FFY00/python-pyproject-metadata";
     changelog = "https://github.com/FFY00/python-pyproject-metadata/blob/${version}/CHANGELOG.rst";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyptlib/default.nix b/pkgs/development/python-modules/pyptlib/default.nix
index 04a7a13248a2..b9531e57b4b1 100644
--- a/pkgs/development/python-modules/pyptlib/default.nix
+++ b/pkgs/development/python-modules/pyptlib/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/pyptlib/";
     description = "Python implementation of the Pluggable Transports for Circumvention specification for Tor";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyquery/default.nix b/pkgs/development/python-modules/pyquery/default.nix
index e066b9258411..2eb4c250b1d2 100644
--- a/pkgs/development/python-modules/pyquery/default.nix
+++ b/pkgs/development/python-modules/pyquery/default.nix
@@ -64,5 +64,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/gawel/pyquery";
     changelog = "https://github.com/gawel/pyquery/blob/${version}/CHANGES.rst";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyrfc3339/default.nix b/pkgs/development/python-modules/pyrfc3339/default.nix
index bf2abeb811d6..fbbc3181b81c 100644
--- a/pkgs/development/python-modules/pyrfc3339/default.nix
+++ b/pkgs/development/python-modules/pyrfc3339/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     description = "Generate and parse RFC 3339 timestamps";
     homepage = "https://github.com/kurtraschke/pyRFC3339";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pysftp/default.nix b/pkgs/development/python-modules/pysftp/default.nix
index 08ea007ba7b1..3ce300b31db7 100644
--- a/pkgs/development/python-modules/pysftp/default.nix
+++ b/pkgs/development/python-modules/pysftp/default.nix
@@ -23,6 +23,7 @@ buildPythonPackage rec {
     homepage = "https://bitbucket.org/dundeemt/pysftp";
     description = "Friendly face on SFTP";
     license = licenses.mit;
+    maintainers = [ ];
     longDescription = ''
       A simple interface to SFTP. The module offers high level abstractions
       and task based routines to handle your SFTP needs. Checkout the Cook
diff --git a/pkgs/development/python-modules/pysolr/default.nix b/pkgs/development/python-modules/pysolr/default.nix
index 0ea9ceb5eca9..307cdb60fa0e 100644
--- a/pkgs/development/python-modules/pysolr/default.nix
+++ b/pkgs/development/python-modules/pysolr/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     description = "Lightweight Python wrapper for Apache Solr";
     homepage = "https://github.com/toastdriven/pysolr/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pysrt/default.nix b/pkgs/development/python-modules/pysrt/default.nix
index 9be5028a8787..d00ddc1ac20c 100644
--- a/pkgs/development/python-modules/pysrt/default.nix
+++ b/pkgs/development/python-modules/pysrt/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/byroot/pysrt";
     license = licenses.gpl3Only;
+    maintainers = [ ];
     description = "Python library used to edit or create SubRip files";
     mainProgram = "srt";
   };
diff --git a/pkgs/development/python-modules/pystemmer/default.nix b/pkgs/development/python-modules/pystemmer/default.nix
index bddc42a816b0..7c81f33afd63 100644
--- a/pkgs/development/python-modules/pystemmer/default.nix
+++ b/pkgs/development/python-modules/pystemmer/default.nix
@@ -59,6 +59,7 @@ buildPythonPackage rec {
       bsd3
       mit
     ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/pytest-catchlog/default.nix b/pkgs/development/python-modules/pytest-catchlog/default.nix
index e4e2dffdbb29..5ef9a6b41b6d 100644
--- a/pkgs/development/python-modules/pytest-catchlog/default.nix
+++ b/pkgs/development/python-modules/pytest-catchlog/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     license = licenses.mit;
+    maintainers = [ ];
     homepage = "https://pypi.python.org/pypi/pytest-catchlog/";
     description = "py.test plugin to catch log messages. This is a fork of pytest-capturelog";
   };
diff --git a/pkgs/development/python-modules/pytest-cov/default.nix b/pkgs/development/python-modules/pytest-cov/default.nix
index 07f162465f9e..3fcb29ff8775 100644
--- a/pkgs/development/python-modules/pytest-cov/default.nix
+++ b/pkgs/development/python-modules/pytest-cov/default.nix
@@ -41,5 +41,6 @@ buildPythonPackage rec {
     description = "Plugin for coverage reporting with support for both centralised and distributed testing, including subprocesses and multiprocessing";
     homepage = "https://github.com/pytest-dev/pytest-cov";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest-django/default.nix b/pkgs/development/python-modules/pytest-django/default.nix
index 71e6e66c5b5b..3a53c919472e 100644
--- a/pkgs/development/python-modules/pytest-django/default.nix
+++ b/pkgs/development/python-modules/pytest-django/default.nix
@@ -55,5 +55,6 @@ buildPythonPackage rec {
     description = "Pytest plugin for testing of Django applications";
     homepage = "https://pytest-django.readthedocs.org/en/latest/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest-expect/default.nix b/pkgs/development/python-modules/pytest-expect/default.nix
index 0a8211cdb2dd..5713742ec00f 100644
--- a/pkgs/development/python-modules/pytest-expect/default.nix
+++ b/pkgs/development/python-modules/pytest-expect/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     description = "py.test plugin to store test expectations and mark tests based on them";
     homepage = "https://github.com/gsnedders/pytest-expect";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest-flakes/default.nix b/pkgs/development/python-modules/pytest-flakes/default.nix
index 6c9a42cd632a..286ade8323a1 100644
--- a/pkgs/development/python-modules/pytest-flakes/default.nix
+++ b/pkgs/development/python-modules/pytest-flakes/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     license = licenses.mit;
+    maintainers = [ ];
     homepage = "https://pypi.python.org/pypi/pytest-flakes";
     description = "pytest plugin to check source code with pyflakes";
   };
diff --git a/pkgs/development/python-modules/pytest-raisesregexp/default.nix b/pkgs/development/python-modules/pytest-raisesregexp/default.nix
index e6ce1e3a96e2..5aa7dde1cd73 100644
--- a/pkgs/development/python-modules/pytest-raisesregexp/default.nix
+++ b/pkgs/development/python-modules/pytest-raisesregexp/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Simple pytest plugin to look for regex in Exceptions";
     homepage = "https://github.com/Walkman/pytest_raisesregexp";
     license = with licenses; [ mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest-subtesthack/default.nix b/pkgs/development/python-modules/pytest-subtesthack/default.nix
index abf57ae1832a..bf77f79bd97f 100644
--- a/pkgs/development/python-modules/pytest-subtesthack/default.nix
+++ b/pkgs/development/python-modules/pytest-subtesthack/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Terrible plugin to set up and tear down fixtures within the test function itself";
     homepage = "https://github.com/untitaker/pytest-subtesthack";
     license = licenses.publicDomain;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest-tornado/default.nix b/pkgs/development/python-modules/pytest-tornado/default.nix
index b4851ea3a50a..2e1e6b1e93ad 100644
--- a/pkgs/development/python-modules/pytest-tornado/default.nix
+++ b/pkgs/development/python-modules/pytest-tornado/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Py.test plugin providing fixtures and markers to simplify testing of asynchronous tornado applications";
     homepage = "https://github.com/eugeniy/pytest-tornado";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest-warnings/default.nix b/pkgs/development/python-modules/pytest-warnings/default.nix
index d79138af5f41..2fab7d07fa62 100644
--- a/pkgs/development/python-modules/pytest-warnings/default.nix
+++ b/pkgs/development/python-modules/pytest-warnings/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Plugin to list Python warnings in pytest report";
     homepage = "https://github.com/fschulze/pytest-warnings";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytestcache/default.nix b/pkgs/development/python-modules/pytestcache/default.nix
index dbed88eb85fa..ebc1ae161af5 100644
--- a/pkgs/development/python-modules/pytestcache/default.nix
+++ b/pkgs/development/python-modules/pytestcache/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     license = licenses.mit;
+    maintainers = [ ];
     homepage = "https://pypi.python.org/pypi/pytest-cache/";
     description = "pytest plugin with mechanisms for caching across test runs";
   };
diff --git a/pkgs/development/python-modules/python-ctags3/default.nix b/pkgs/development/python-modules/python-ctags3/default.nix
index aa82db324c16..cb339ade64b6 100644
--- a/pkgs/development/python-modules/python-ctags3/default.nix
+++ b/pkgs/development/python-modules/python-ctags3/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     inherit (src.meta) homepage;
     description = "Ctags indexing python bindings";
     license = licenses.lgpl3Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-editor/default.nix b/pkgs/development/python-modules/python-editor/default.nix
index 21ae55ef6701..88cb769d6a70 100644
--- a/pkgs/development/python-modules/python-editor/default.nix
+++ b/pkgs/development/python-modules/python-editor/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage {
     description = "Library that provides the `editor` module for programmatically";
     homepage = "https://github.com/fmoo/python-editor";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
index 031efa7b31e3..a5d497e382d2 100644
--- a/pkgs/development/python-modules/python-etcd/default.nix
+++ b/pkgs/development/python-modules/python-etcd/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage {
     description = "Python client for Etcd";
     homepage = "https://github.com/jplana/python-etcd";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index ebb042b848ec..1113bd32b541 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -73,5 +73,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/python-ldap/python-ldap";
     homepage = "https://www.python-ldap.org/";
     license = licenses.psfl;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-linux-procfs/default.nix b/pkgs/development/python-modules/python-linux-procfs/default.nix
index 3a0ed111cb5c..bd8f46e108cd 100644
--- a/pkgs/development/python-modules/python-linux-procfs/default.nix
+++ b/pkgs/development/python-modules/python-linux-procfs/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     mainProgram = "pflags";
     homepage = "https://git.kernel.org/pub/scm/libs/python/python-linux-procfs/python-linux-procfs.git/";
     license = licenses.gpl2Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-lzf/default.nix b/pkgs/development/python-modules/python-lzf/default.nix
index c2592f956253..553696d2ec7c 100644
--- a/pkgs/development/python-modules/python-lzf/default.nix
+++ b/pkgs/development/python-modules/python-lzf/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
     description = "liblzf python bindings";
     homepage = "https://github.com/teepark/python-lzf";
     license = licenses.mit;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/python-oauth2/default.nix b/pkgs/development/python-modules/python-oauth2/default.nix
index 14bf4a05a425..8131bd5ad443 100644
--- a/pkgs/development/python-modules/python-oauth2/default.nix
+++ b/pkgs/development/python-modules/python-oauth2/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "Framework that aims at making it easy to provide authentication via OAuth 2.0 within an application stack";
     homepage = "https://github.com/wndhydrnt/python-oauth2";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-simple-hipchat/default.nix b/pkgs/development/python-modules/python-simple-hipchat/default.nix
index 61b1fa8eab31..e302d6d682f0 100644
--- a/pkgs/development/python-modules/python-simple-hipchat/default.nix
+++ b/pkgs/development/python-modules/python-simple-hipchat/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Easy peasy wrapper for HipChat's v1 API";
     homepage = "https://github.com/kurttheviking/simple-hipchat-py";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-wifi/default.nix b/pkgs/development/python-modules/python-wifi/default.nix
index 2dfd18079c72..3d92652ebf66 100644
--- a/pkgs/development/python-modules/python-wifi/default.nix
+++ b/pkgs/development/python-modules/python-wifi/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
       lgpl2Plus
       gpl2Plus
     ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python3-openid/default.nix b/pkgs/development/python-modules/python3-openid/default.nix
index e096743e909d..1ae14225d150 100644
--- a/pkgs/development/python-modules/python3-openid/default.nix
+++ b/pkgs/development/python-modules/python3-openid/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     description = "OpenID support for modern servers and consumers";
     homepage = "https://github.com/necaris/python3-openid";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pythondialog/default.nix b/pkgs/development/python-modules/pythondialog/default.nix
index 59d7e96a6b62..0cce1923cdb5 100644
--- a/pkgs/development/python-modules/pythondialog/default.nix
+++ b/pkgs/development/python-modules/pythondialog/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Python interface to the UNIX dialog utility and mostly-compatible programs";
     homepage = "http://pythondialog.sourceforge.net/";
     license = licenses.lgpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytzdata/default.nix b/pkgs/development/python-modules/pytzdata/default.nix
index 8b66daba06af..4af54bb2ff36 100644
--- a/pkgs/development/python-modules/pytzdata/default.nix
+++ b/pkgs/development/python-modules/pytzdata/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Timezone database for Python";
     homepage = "https://github.com/sdispater/pytzdata";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pywatchman/default.nix b/pkgs/development/python-modules/pywatchman/default.nix
index f51d3c2dbce5..3ae21899b663 100644
--- a/pkgs/development/python-modules/pywatchman/default.nix
+++ b/pkgs/development/python-modules/pywatchman/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Watchman client for Python";
     homepage = "https://facebook.github.io/watchman/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pywavelets/default.nix b/pkgs/development/python-modules/pywavelets/default.nix
index 149b9fb57fd8..64dcf1340b21 100644
--- a/pkgs/development/python-modules/pywavelets/default.nix
+++ b/pkgs/development/python-modules/pywavelets/default.nix
@@ -56,5 +56,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PyWavelets/pywt";
     changelog = "https://github.com/PyWavelets/pywt/releases/tag/v${version}";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyx/default.nix b/pkgs/development/python-modules/pyx/default.nix
index 0cb5b39462e6..7c76c599cb0f 100644
--- a/pkgs/development/python-modules/pyx/default.nix
+++ b/pkgs/development/python-modules/pyx/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Python package for the generation of PostScript, PDF, and SVG files";
     homepage = "https://pyx.sourceforge.net/";
     license = with licenses; [ gpl2 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index 67fd9778ebb3..9a2b55dac825 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -23,6 +23,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
     license = licenses.lgpl21Plus;
+    maintainers = [ ];
     inherit (pkgs.attr.meta) platforms;
   };
 }
diff --git a/pkgs/development/python-modules/pyxlsb/default.nix b/pkgs/development/python-modules/pyxlsb/default.nix
index 36e33930d47d..4a9aa574b9d0 100644
--- a/pkgs/development/python-modules/pyxlsb/default.nix
+++ b/pkgs/development/python-modules/pyxlsb/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     description = "Excel 2007-2010 Binary Workbook (xlsb) parser";
     homepage = "https://github.com/willtrnr/pyxlsb";
     license = licenses.lgpl3Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/qtpy/default.nix b/pkgs/development/python-modules/qtpy/default.nix
index cdac0a59c71d..cdf4e7320753 100644
--- a/pkgs/development/python-modules/qtpy/default.nix
+++ b/pkgs/development/python-modules/qtpy/default.nix
@@ -50,5 +50,6 @@ buildPythonPackage rec {
     mainProgram = "qtpy";
     homepage = "https://github.com/spyder-ide/qtpy";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/random2/default.nix b/pkgs/development/python-modules/random2/default.nix
index 89d544e54a9b..62e31a3cd29a 100644
--- a/pkgs/development/python-modules/random2/default.nix
+++ b/pkgs/development/python-modules/random2/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "http://pypi.python.org/pypi/random2";
     description = "Python 3 compatible Python 2 `random` Module";
     license = licenses.psfl;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/re-assert/default.nix b/pkgs/development/python-modules/re-assert/default.nix
index 5dc156b15053..f915d9b1e1fc 100644
--- a/pkgs/development/python-modules/re-assert/default.nix
+++ b/pkgs/development/python-modules/re-assert/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
   meta = {
     description = "Show where your regex match assertion failed";
     license = lib.licenses.mit;
+    maintainers = [ ];
     homepage = "https://github.com/asottile/re-assert";
   };
 }
diff --git a/pkgs/development/python-modules/readthedocs-sphinx-ext/default.nix b/pkgs/development/python-modules/readthedocs-sphinx-ext/default.nix
index 6d974563bc1e..63beb1351029 100644
--- a/pkgs/development/python-modules/readthedocs-sphinx-ext/default.nix
+++ b/pkgs/development/python-modules/readthedocs-sphinx-ext/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     description = "Sphinx extension for Read the Docs overrides";
     homepage = "https://github.com/rtfd/readthedocs-sphinx-ext";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/recommonmark/default.nix b/pkgs/development/python-modules/recommonmark/default.nix
index 0569adc5b93e..e9dcb67bbd3e 100644
--- a/pkgs/development/python-modules/recommonmark/default.nix
+++ b/pkgs/development/python-modules/recommonmark/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     description = "Docutils-compatibility bridge to CommonMark";
     homepage = "https://github.com/rtfd/recommonmark";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/recursive-pth-loader/default.nix b/pkgs/development/python-modules/recursive-pth-loader/default.nix
index c5a21d488fcf..277a6b10d8ef 100644
--- a/pkgs/development/python-modules/recursive-pth-loader/default.nix
+++ b/pkgs/development/python-modules/recursive-pth-loader/default.nix
@@ -20,5 +20,6 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Enable recursive processing of pth files anywhere in sys.path";
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/redis/default.nix b/pkgs/development/python-modules/redis/default.nix
index 8cee5fa57311..822745b8a430 100644
--- a/pkgs/development/python-modules/redis/default.nix
+++ b/pkgs/development/python-modules/redis/default.nix
@@ -66,5 +66,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/redis/redis-py";
     changelog = "https://github.com/redis/redis-py/releases/tag/v${version}";
     license = with licenses; [ mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/reikna/default.nix b/pkgs/development/python-modules/reikna/default.nix
index 95bdca651be5..5362f6a7a595 100644
--- a/pkgs/development/python-modules/reikna/default.nix
+++ b/pkgs/development/python-modules/reikna/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     description = "GPGPU algorithms for PyCUDA and PyOpenCL";
     homepage = "https://github.com/fjarri/reikna";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/repocheck/default.nix b/pkgs/development/python-modules/repocheck/default.nix
index d5df17ae89fd..f6683a30d0eb 100644
--- a/pkgs/development/python-modules/repocheck/default.nix
+++ b/pkgs/development/python-modules/repocheck/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Check the status of code repositories under a root directory";
     mainProgram = "repocheck";
     license = licenses.gpl3Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/requests-download/default.nix b/pkgs/development/python-modules/requests-download/default.nix
index 63390f71e1fd..05eb90b95b8b 100644
--- a/pkgs/development/python-modules/requests-download/default.nix
+++ b/pkgs/development/python-modules/requests-download/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Download files using requests and save them to a target path";
     homepage = "https://www.github.com/takluyver/requests_download";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/restructuredtext-lint/default.nix b/pkgs/development/python-modules/restructuredtext-lint/default.nix
index 29249205de92..12874a56b486 100644
--- a/pkgs/development/python-modules/restructuredtext-lint/default.nix
+++ b/pkgs/development/python-modules/restructuredtext-lint/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/twolfson/restructuredtext-lint";
     changelog = "https://github.com/twolfson/restructuredtext-lint/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.unlicense;
+    maintainers = [ ];
     mainProgram = "rst-lint";
   };
 }
diff --git a/pkgs/development/python-modules/rethinkdb/default.nix b/pkgs/development/python-modules/rethinkdb/default.nix
index 2a3f6c1db08a..9f1a29bbff52 100644
--- a/pkgs/development/python-modules/rethinkdb/default.nix
+++ b/pkgs/development/python-modules/rethinkdb/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "Python driver library for the RethinkDB database server";
     homepage = "https://github.com/RethinkDB/rethinkdb-python";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/retry-decorator/default.nix b/pkgs/development/python-modules/retry-decorator/default.nix
index 7d63966c08a0..c12ad99d88e5 100644
--- a/pkgs/development/python-modules/retry-decorator/default.nix
+++ b/pkgs/development/python-modules/retry-decorator/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pnpnpn/retry-decorator";
     changelog = "https://github.com/pnpnpn/retry-decorator/releases/tag/v${version}";
     license = with licenses; [ asl20 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/retry/default.nix b/pkgs/development/python-modules/retry/default.nix
index c4df5b909e44..d2c59ea08c5c 100644
--- a/pkgs/development/python-modules/retry/default.nix
+++ b/pkgs/development/python-modules/retry/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     description = "Easy to use retry decorator";
     homepage = "https://github.com/invl/retry";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/robot-detection/default.nix b/pkgs/development/python-modules/robot-detection/default.nix
index 0e582aa3867b..44b2ae87b6b5 100644
--- a/pkgs/development/python-modules/robot-detection/default.nix
+++ b/pkgs/development/python-modules/robot-detection/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Library for detecting if a HTTP User Agent header is likely to be a bot";
     homepage = "https://github.com/rory/robot-detection";
     license = licenses.gpl3Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/robotframework-sshlibrary/default.nix b/pkgs/development/python-modules/robotframework-sshlibrary/default.nix
index c8717a2ed2ac..264cf4fddbc5 100644
--- a/pkgs/development/python-modules/robotframework-sshlibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-sshlibrary/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     description = "SSHLibrary is a Robot Framework test library for SSH and SFTP";
     homepage = "https://github.com/robotframework/SSHLibrary";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/robotsuite/default.nix b/pkgs/development/python-modules/robotsuite/default.nix
index dc19ae15154e..ac27ad85c020 100644
--- a/pkgs/development/python-modules/robotsuite/default.nix
+++ b/pkgs/development/python-modules/robotsuite/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     description = "Python unittest test suite for Robot Framework";
     homepage = "https://github.com/collective/robotsuite/";
     license = licenses.gpl3Only;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/rocket-errbot/default.nix b/pkgs/development/python-modules/rocket-errbot/default.nix
index 57c9d2eeae31..7459f6691e63 100644
--- a/pkgs/development/python-modules/rocket-errbot/default.nix
+++ b/pkgs/development/python-modules/rocket-errbot/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/errbotio/rocket";
     description = "Modern, multi-threaded and extensible web server";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/roku/default.nix b/pkgs/development/python-modules/roku/default.nix
index 5041ec57ab1a..3df2d7c69ccd 100644
--- a/pkgs/development/python-modules/roku/default.nix
+++ b/pkgs/development/python-modules/roku/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     description = "Screw remotes. Control your Roku with Python";
     homepage = "https://github.com/jcarbaugh/python-roku";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/roman/default.nix b/pkgs/development/python-modules/roman/default.nix
index 83ab749a7889..3823a1ff6594 100644
--- a/pkgs/development/python-modules/roman/default.nix
+++ b/pkgs/development/python-modules/roman/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
     description = "Integer to Roman numerals converter";
     homepage = "https://pypi.python.org/pypi/roman";
     license = licenses.psfl;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/rpdb/default.nix b/pkgs/development/python-modules/rpdb/default.nix
index ae689da1474e..c5fe40fa574f 100644
--- a/pkgs/development/python-modules/rpdb/default.nix
+++ b/pkgs/development/python-modules/rpdb/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "pdb wrapper with remote access via tcp socket";
     homepage = "https://github.com/tamentis/rpdb";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
index e6ae0e7fd61e..4ba365f04735 100644
--- a/pkgs/development/python-modules/rsa/default.nix
+++ b/pkgs/development/python-modules/rsa/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://stuvel.eu/rsa";
     license = licenses.asl20;
+    maintainers = [ ];
     description = "Pure-Python RSA implementation";
   };
 }
diff --git a/pkgs/development/python-modules/rtslib/default.nix b/pkgs/development/python-modules/rtslib/default.nix
index d4643c8839c1..f31037a21390 100644
--- a/pkgs/development/python-modules/rtslib/default.nix
+++ b/pkgs/development/python-modules/rtslib/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
     mainProgram = "targetctl";
     homepage = "https://github.com/open-iscsi/rtslib-fb";
     license = licenses.asl20;
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/seaborn/default.nix b/pkgs/development/python-modules/seaborn/default.nix
index 74987d59dcc4..78b659ea27f8 100644
--- a/pkgs/development/python-modules/seaborn/default.nix
+++ b/pkgs/development/python-modules/seaborn/default.nix
@@ -69,5 +69,6 @@ buildPythonPackage rec {
     homepage = "https://seaborn.pydata.org/";
     changelog = "https://github.com/mwaskom/seaborn/blob/master/doc/whatsnew/${src.rev}.rst";
     license = with licenses; [ bsd3 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sentinel/default.nix b/pkgs/development/python-modules/sentinel/default.nix
index e89a52fa0fbb..8fb610e5b53e 100644
--- a/pkgs/development/python-modules/sentinel/default.nix
+++ b/pkgs/development/python-modules/sentinel/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Create sentinel and singleton objects";
     homepage = "https://github.com/eddieantonio/sentinel";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sepaxml/default.nix b/pkgs/development/python-modules/sepaxml/default.nix
index d1e12b2ae1fa..b8b27cf25eb0 100644
--- a/pkgs/development/python-modules/sepaxml/default.nix
+++ b/pkgs/development/python-modules/sepaxml/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     description = "SEPA Direct Debit XML generation in python";
     homepage = "https://github.com/raphaelm/python-sepaxml/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/setuptools-git/default.nix b/pkgs/development/python-modules/setuptools-git/default.nix
index ae5b4224ad0f..c1c6a1d6a507 100644
--- a/pkgs/development/python-modules/setuptools-git/default.nix
+++ b/pkgs/development/python-modules/setuptools-git/default.nix
@@ -22,5 +22,6 @@ buildPythonPackage rec {
     description = "Setuptools revision control system plugin for Git";
     homepage = "https://pypi.python.org/pypi/setuptools-git";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/simplebayes/default.nix b/pkgs/development/python-modules/simplebayes/default.nix
index bfa761b59e44..27d7039789a5 100644
--- a/pkgs/development/python-modules/simplebayes/default.nix
+++ b/pkgs/development/python-modules/simplebayes/default.nix
@@ -34,5 +34,6 @@ buildPythonPackage {
     description = "Memory-based naive bayesian text classifier";
     homepage = "https://github.com/hickeroar/simplebayes";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/simplegeneric/default.nix b/pkgs/development/python-modules/simplegeneric/default.nix
index 274b0a6ebb02..fba5e9f55c01 100644
--- a/pkgs/development/python-modules/simplegeneric/default.nix
+++ b/pkgs/development/python-modules/simplegeneric/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
     description = "Simple generic functions";
     homepage = "http://cheeseshop.python.org/pypi/simplegeneric";
     license = lib.licenses.zpl21;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/skl2onnx/default.nix b/pkgs/development/python-modules/skl2onnx/default.nix
index 8d258c18883c..31c2804a3124 100644
--- a/pkgs/development/python-modules/skl2onnx/default.nix
+++ b/pkgs/development/python-modules/skl2onnx/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage rec {
   meta = {
     description = "Convert scikit-learn models to ONNX";
     license = with lib.licenses; [ asl20 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sleekxmpp/default.nix b/pkgs/development/python-modules/sleekxmpp/default.nix
index 9c8031a6b878..2efa88bbf60e 100644
--- a/pkgs/development/python-modules/sleekxmpp/default.nix
+++ b/pkgs/development/python-modules/sleekxmpp/default.nix
@@ -32,6 +32,7 @@ buildPythonPackage rec {
       (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
     description = "XMPP library for Python";
     license = licenses.mit;
+    maintainers = [ ];
     homepage = "http://sleekxmpp.com/";
   };
 }
diff --git a/pkgs/development/python-modules/slob/default.nix b/pkgs/development/python-modules/slob/default.nix
index 3e72030896d5..2b95d464c981 100644
--- a/pkgs/development/python-modules/slob/default.nix
+++ b/pkgs/development/python-modules/slob/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage {
     description = "Reference implementation of the slob (sorted list of blobs) format";
     mainProgram = "slob";
     license = licenses.gpl3Only;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
index 5bfe0e6c191b..fda2ef0502b4 100644
--- a/pkgs/development/python-modules/sniffio/default.nix
+++ b/pkgs/development/python-modules/sniffio/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/python-trio/sniffio";
     license = licenses.asl20;
+    maintainers = [ ];
     description = "Sniff out which async library your code is running under";
   };
 }
diff --git a/pkgs/development/python-modules/snowballstemmer/default.nix b/pkgs/development/python-modules/snowballstemmer/default.nix
index 37a2a51390d8..d101e96eb0f7 100644
--- a/pkgs/development/python-modules/snowballstemmer/default.nix
+++ b/pkgs/development/python-modules/snowballstemmer/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
     description = "16 stemmer algorithms (15 + Poerter English stemmer) generated from Snowball algorithms";
     homepage = "http://sigal.saimon.org/en/latest/index.html";
     license = licenses.bsd3;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/socksipy-branch/default.nix b/pkgs/development/python-modules/socksipy-branch/default.nix
index e09d1aeb025a..e3adb03403da 100644
--- a/pkgs/development/python-modules/socksipy-branch/default.nix
+++ b/pkgs/development/python-modules/socksipy-branch/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     homepage = "http://code.google.com/p/socksipy-branch/";
     description = "This Python module allows you to create TCP connections through a SOCKS proxy without any special effort";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sorl-thumbnail/default.nix b/pkgs/development/python-modules/sorl-thumbnail/default.nix
index de3fd466ec6e..57670f279c88 100644
--- a/pkgs/development/python-modules/sorl-thumbnail/default.nix
+++ b/pkgs/development/python-modules/sorl-thumbnail/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     description = "Thumbnails for Django";
     changelog = "https://github.com/jazzband/sorl-thumbnail/blob/${version}/CHANGES.rst";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sounddevice/default.nix b/pkgs/development/python-modules/sounddevice/default.nix
index a4140a8a7f8a..d21ee0e0da3e 100644
--- a/pkgs/development/python-modules/sounddevice/default.nix
+++ b/pkgs/development/python-modules/sounddevice/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     description = "Play and Record Sound with Python";
     homepage = "http://python-sounddevice.rtfd.org/";
     license = with lib.licenses; [ mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/soundfile/default.nix b/pkgs/development/python-modules/soundfile/default.nix
index 3e421ab2ac86..4fd7819781e5 100644
--- a/pkgs/development/python-modules/soundfile/default.nix
+++ b/pkgs/development/python-modules/soundfile/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "Audio library based on libsndfile, CFFI and NumPy";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
     homepage = "https://github.com/bastibe/python-soundfile";
   };
 }
diff --git a/pkgs/development/python-modules/sparqlwrapper/default.nix b/pkgs/development/python-modules/sparqlwrapper/default.nix
index 20c32f52379f..bd19dbfed4dd 100644
--- a/pkgs/development/python-modules/sparqlwrapper/default.nix
+++ b/pkgs/development/python-modules/sparqlwrapper/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     mainProgram = "rqw";
     homepage = "http://rdflib.github.io/sparqlwrapper";
     license = licenses.w3c;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
index b53a9849ac06..2e82c9488d65 100644
--- a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
@@ -54,5 +54,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/readthedocs/sphinx_rtd_theme";
     changelog = "https://github.com/readthedocs/sphinx_rtd_theme/blob/${version}/docs/changelog.rst";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sphinx-testing/default.nix b/pkgs/development/python-modules/sphinx-testing/default.nix
index ec2f2055e333..7acd12b33fb0 100644
--- a/pkgs/development/python-modules/sphinx-testing/default.nix
+++ b/pkgs/development/python-modules/sphinx-testing/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/sphinx-doc/sphinx-testing";
     license = lib.licenses.bsd2;
+    maintainers = [ ];
     description = "Testing utility classes and functions for Sphinx extensions";
   };
 }
diff --git a/pkgs/development/python-modules/sphinxcontrib-httpdomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-httpdomain/default.nix
index a483e50deea3..4a3a5f6dfebb 100644
--- a/pkgs/development/python-modules/sphinxcontrib-httpdomain/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-httpdomain/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Provides a Sphinx domain for describing RESTful HTTP APIs";
     homepage = "https://bitbucket.org/birkenfeld/sphinx-contrib";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sphinxcontrib-newsfeed/default.nix b/pkgs/development/python-modules/sphinxcontrib-newsfeed/default.nix
index 2f7b6c1ee34d..95b71d71bda7 100644
--- a/pkgs/development/python-modules/sphinxcontrib-newsfeed/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-newsfeed/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     description = "Extension for adding a simple Blog, News or Announcements section to a Sphinx website";
     homepage = "https://github.com/prometheusresearch/sphinxcontrib-newsfeed";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sphinxcontrib-websupport/default.nix b/pkgs/development/python-modules/sphinxcontrib-websupport/default.nix
index a30a5a980905..7deba95c07fb 100644
--- a/pkgs/development/python-modules/sphinxcontrib-websupport/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-websupport/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "Sphinx API for Web Apps";
     homepage = "http://sphinx-doc.org/";
     license = lib.licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
index b3540712d926..a1bbb6f4d814 100644
--- a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/kvesteri/sqlalchemy-i18n";
     description = "Internationalization extension for SQLAlchemy models";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sqlalchemy/1_4.nix b/pkgs/development/python-modules/sqlalchemy/1_4.nix
index 2384a4f0c056..7097092eaa20 100644
--- a/pkgs/development/python-modules/sqlalchemy/1_4.nix
+++ b/pkgs/development/python-modules/sqlalchemy/1_4.nix
@@ -105,5 +105,6 @@ buildPythonPackage rec {
     description = "Database Toolkit for Python";
     homepage = "https://github.com/sqlalchemy/sqlalchemy";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 06ce40e7e336..598e886fea9f 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -117,5 +117,6 @@ buildPythonPackage rec {
     description = "Python SQL toolkit and Object Relational Mapper";
     homepage = "http://www.sqlalchemy.org/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sqlparse/default.nix b/pkgs/development/python-modules/sqlparse/default.nix
index 69c91cf65c0c..354bf33ad9d1 100644
--- a/pkgs/development/python-modules/sqlparse/default.nix
+++ b/pkgs/development/python-modules/sqlparse/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/andialbrecht/sqlparse";
     changelog = "https://github.com/andialbrecht/sqlparse/blob/${version}/CHANGELOG";
     license = licenses.bsd3;
+    maintainers = [ ];
     mainProgram = "sqlformat";
   };
 }
diff --git a/pkgs/development/python-modules/srsly/default.nix b/pkgs/development/python-modules/srsly/default.nix
index 5d40ccd3a06e..f537db953b10 100644
--- a/pkgs/development/python-modules/srsly/default.nix
+++ b/pkgs/development/python-modules/srsly/default.nix
@@ -49,5 +49,6 @@ buildPythonPackage rec {
     description = "Modern high-performance serialization utilities for Python";
     homepage = "https://github.com/explosion/srsly";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/statsmodels/default.nix b/pkgs/development/python-modules/statsmodels/default.nix
index d917d3ebf735..c6f823cb6ea3 100644
--- a/pkgs/development/python-modules/statsmodels/default.nix
+++ b/pkgs/development/python-modules/statsmodels/default.nix
@@ -64,5 +64,6 @@ buildPythonPackage rec {
     homepage = "https://www.github.com/statsmodels/statsmodels";
     changelog = "https://github.com/statsmodels/statsmodels/releases/tag/v${version}";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/svgwrite/default.nix b/pkgs/development/python-modules/svgwrite/default.nix
index 24bb2622ecc1..1112c4b4b9b8 100644
--- a/pkgs/development/python-modules/svgwrite/default.nix
+++ b/pkgs/development/python-modules/svgwrite/default.nix
@@ -32,5 +32,6 @@ buildPythonPackage rec {
     description = "Python library to create SVG drawings";
     homepage = "https://github.com/mozman/svgwrite";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/swagger-ui-bundle/default.nix b/pkgs/development/python-modules/swagger-ui-bundle/default.nix
index b71ae59cca9b..32e5b743bd06 100644
--- a/pkgs/development/python-modules/swagger-ui-bundle/default.nix
+++ b/pkgs/development/python-modules/swagger-ui-bundle/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     description = "bundled swagger-ui pip package";
     homepage = "https://github.com/dtkav/swagger_ui_bundle";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tabulate/default.nix b/pkgs/development/python-modules/tabulate/default.nix
index d0c635cc919c..33682150b1dc 100644
--- a/pkgs/development/python-modules/tabulate/default.nix
+++ b/pkgs/development/python-modules/tabulate/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     mainProgram = "tabulate";
     homepage = "https://github.com/astanin/python-tabulate";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/telegram/default.nix b/pkgs/development/python-modules/telegram/default.nix
index c706a7b7dad7..19f24f30096b 100644
--- a/pkgs/development/python-modules/telegram/default.nix
+++ b/pkgs/development/python-modules/telegram/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/liluo/telegram";
     description = "Telegram APIs";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/termcolor/default.nix b/pkgs/development/python-modules/termcolor/default.nix
index 1755f671b3ee..f705b8e23eaf 100644
--- a/pkgs/development/python-modules/termcolor/default.nix
+++ b/pkgs/development/python-modules/termcolor/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     description = "ANSI color formatting for output in terminal";
     homepage = "https://github.com/termcolor/termcolor";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/terminaltables/default.nix b/pkgs/development/python-modules/terminaltables/default.nix
index f88cc61838da..40992a1d8640 100644
--- a/pkgs/development/python-modules/terminaltables/default.nix
+++ b/pkgs/development/python-modules/terminaltables/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Display simple tables in terminals";
     homepage = "https://github.com/Robpol86/terminaltables";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/termstyle/default.nix b/pkgs/development/python-modules/termstyle/default.nix
index a3d752b7e7a7..54ba85c3cda6 100644
--- a/pkgs/development/python-modules/termstyle/default.nix
+++ b/pkgs/development/python-modules/termstyle/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Console colouring for python";
     homepage = "https://pypi.python.org/pypi/python-termstyle/0.1.10";
     license = licenses.bsdOriginal;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/testpath/default.nix b/pkgs/development/python-modules/testpath/default.nix
index 913226ddc78b..b052b67e3bc6 100644
--- a/pkgs/development/python-modules/testpath/default.nix
+++ b/pkgs/development/python-modules/testpath/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Test utilities for code working with files and commands";
     license = licenses.mit;
+    maintainers = [ ];
     homepage = "https://github.com/jupyter/testpath";
   };
 }
diff --git a/pkgs/development/python-modules/testrepository/default.nix b/pkgs/development/python-modules/testrepository/default.nix
index ec6a5d662425..c91ea655a9be 100644
--- a/pkgs/development/python-modules/testrepository/default.nix
+++ b/pkgs/development/python-modules/testrepository/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage rec {
     mainProgram = "testr";
     homepage = "https://pypi.python.org/pypi/testrepository";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/testresources/default.nix b/pkgs/development/python-modules/testresources/default.nix
index 7d4710c74388..ed69dfb269c7 100644
--- a/pkgs/development/python-modules/testresources/default.nix
+++ b/pkgs/development/python-modules/testresources/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
     description = "Pyunit extension for managing expensive test resources";
     homepage = "https://launchpad.net/testresources";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/testscenarios/default.nix b/pkgs/development/python-modules/testscenarios/default.nix
index f46f4e2f2c1a..c5dcb3373826 100644
--- a/pkgs/development/python-modules/testscenarios/default.nix
+++ b/pkgs/development/python-modules/testscenarios/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage rec {
     description = "Pyunit extension for dependency injection";
     homepage = "https://github.com/testing-cabal/testscenarios";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
index df074958d1cd..25e8575fc56c 100644
--- a/pkgs/development/python-modules/testtools/default.nix
+++ b/pkgs/development/python-modules/testtools/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
     description = "Set of extensions to the Python standard library's unit testing framework";
     homepage = "https://pypi.python.org/pypi/testtools";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/text-unidecode/default.nix b/pkgs/development/python-modules/text-unidecode/default.nix
index dd72689635ee..0010098e322c 100644
--- a/pkgs/development/python-modules/text-unidecode/default.nix
+++ b/pkgs/development/python-modules/text-unidecode/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Most basic Text::Unidecode port";
     homepage = "https://github.com/kmike/text-unidecode";
     license = licenses.artistic1;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/textacy/default.nix b/pkgs/development/python-modules/textacy/default.nix
index 31e94229e771..f5d9302491ea 100644
--- a/pkgs/development/python-modules/textacy/default.nix
+++ b/pkgs/development/python-modules/textacy/default.nix
@@ -67,5 +67,6 @@ buildPythonPackage rec {
     description = "Higher-level text processing, built on spaCy";
     homepage = "https://textacy.readthedocs.io/";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tflearn/default.nix b/pkgs/development/python-modules/tflearn/default.nix
index 3bd15b7fba5e..3b24f796ce82 100644
--- a/pkgs/development/python-modules/tflearn/default.nix
+++ b/pkgs/development/python-modules/tflearn/default.nix
@@ -34,5 +34,6 @@ buildPythonPackage rec {
     description = "Deep learning library featuring a higher-level API for TensorFlow";
     homepage = "https://github.com/tflearn/tflearn";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/threadpool/default.nix b/pkgs/development/python-modules/threadpool/default.nix
index d3e0499b0354..6bf518c34ca8 100644
--- a/pkgs/development/python-modules/threadpool/default.nix
+++ b/pkgs/development/python-modules/threadpool/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     homepage = "https://chrisarndt.de/projects/threadpool/";
     description = "Easy to use object-oriented thread pool framework";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tiledb/default.nix b/pkgs/development/python-modules/tiledb/default.nix
index a9cfbc082c90..ae6a03cd58a2 100644
--- a/pkgs/development/python-modules/tiledb/default.nix
+++ b/pkgs/development/python-modules/tiledb/default.nix
@@ -77,6 +77,7 @@ buildPythonPackage rec {
     description = "Python interface to the TileDB storage manager";
     homepage = "https://github.com/TileDB-Inc/TileDB-Py";
     license = licenses.mit;
+    maintainers = [ ];
     # tiledb/core.cc:556:30: error: ‘struct std::array<long unsigned int, 2>’ has no member named ‘second’
     broken = true;
   };
diff --git a/pkgs/development/python-modules/tilestache/default.nix b/pkgs/development/python-modules/tilestache/default.nix
index 23fe0e26ea7c..9aa8ee5a79e6 100644
--- a/pkgs/development/python-modules/tilestache/default.nix
+++ b/pkgs/development/python-modules/tilestache/default.nix
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     description = "Tile server for rendered geographic data";
     homepage = "http://tilestache.org";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/timelib/default.nix b/pkgs/development/python-modules/timelib/default.nix
index 15e7251dd6a0..011bf70f4418 100644
--- a/pkgs/development/python-modules/timelib/default.nix
+++ b/pkgs/development/python-modules/timelib/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     description = "Parse english textual date descriptions";
     homepage = "https://github.com/pediapress/timelib/";
     license = licenses.zlib;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/timeout-decorator/default.nix b/pkgs/development/python-modules/timeout-decorator/default.nix
index ea7750dfc97e..2ccbfcf80146 100644
--- a/pkgs/development/python-modules/timeout-decorator/default.nix
+++ b/pkgs/development/python-modules/timeout-decorator/default.nix
@@ -16,6 +16,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Timeout decorator";
     license = licenses.mit;
+    maintainers = [ ];
     homepage = "https://github.com/pnpnpn/timeout-decorator";
   };
 }
diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
index ceaea06ebd74..171b4f770eb8 100644
--- a/pkgs/development/python-modules/tlsh/default.nix
+++ b/pkgs/development/python-modules/tlsh/default.nix
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     homepage = "https://tlsh.org/";
     changelog = "https://github.com/trendmicro/tlsh/releases/tag/${version}";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tlslite/default.nix b/pkgs/development/python-modules/tlslite/default.nix
index 069377735f6b..4b59856abd31 100644
--- a/pkgs/development/python-modules/tlslite/default.nix
+++ b/pkgs/development/python-modules/tlslite/default.nix
@@ -17,5 +17,6 @@ buildPythonPackage rec {
     description = "Pure Python implementation of SSL and TLS";
     homepage = "https://pypi.python.org/pypi/tlslite";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tokenlib/default.nix b/pkgs/development/python-modules/tokenlib/default.nix
index 59a19b81a3f9..749fefaf845c 100644
--- a/pkgs/development/python-modules/tokenlib/default.nix
+++ b/pkgs/development/python-modules/tokenlib/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mozilla-services/tokenlib";
     description = "Generic support library for signed-token-based auth schemes";
     license = licenses.mpl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/toolz/default.nix b/pkgs/development/python-modules/toolz/default.nix
index 4d4e0a71c74d..9e3485f0b09b 100644
--- a/pkgs/development/python-modules/toolz/default.nix
+++ b/pkgs/development/python-modules/toolz/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pytoolz/toolz";
     description = "List processing tools and functional utilities";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tornado/4.nix b/pkgs/development/python-modules/tornado/4.nix
index 0381e25d953e..0437d83911dc 100644
--- a/pkgs/development/python-modules/tornado/4.nix
+++ b/pkgs/development/python-modules/tornado/4.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
     description = "Web framework and asynchronous networking library";
     homepage = "https://www.tornadoweb.org/";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tornado/5.nix b/pkgs/development/python-modules/tornado/5.nix
index a1b0d8979e20..02fe58104d82 100644
--- a/pkgs/development/python-modules/tornado/5.nix
+++ b/pkgs/development/python-modules/tornado/5.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
     description = "Web framework and asynchronous networking library";
     homepage = "https://www.tornadoweb.org/";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
index 4c3e8230fba7..e5c88e546fe1 100644
--- a/pkgs/development/python-modules/tqdm/default.nix
+++ b/pkgs/development/python-modules/tqdm/default.nix
@@ -62,5 +62,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/tqdm/tqdm";
     changelog = "https://tqdm.github.io/releases/";
     license = with licenses; [ mit ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/traceback2/default.nix b/pkgs/development/python-modules/traceback2/default.nix
index a0b3eef17ab5..09a96a75c49b 100644
--- a/pkgs/development/python-modules/traceback2/default.nix
+++ b/pkgs/development/python-modules/traceback2/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "Backport of traceback to older supported Pythons";
     homepage = "https://pypi.python.org/pypi/traceback2/";
     license = licenses.psfl;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/traitlets/default.nix b/pkgs/development/python-modules/traitlets/default.nix
index 09a4e2d944ac..9e23428deb9d 100644
--- a/pkgs/development/python-modules/traitlets/default.nix
+++ b/pkgs/development/python-modules/traitlets/default.nix
@@ -48,5 +48,6 @@ buildPythonPackage rec {
     description = "Traitlets Python config system";
     homepage = "https://github.com/ipython/traitlets";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tunigo/default.nix b/pkgs/development/python-modules/tunigo/default.nix
index 034aed0251b3..1a172ad1cbd2 100644
--- a/pkgs/development/python-modules/tunigo/default.nix
+++ b/pkgs/development/python-modules/tunigo/default.nix
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     description = "Python API for the browse feature of Spotify";
     homepage = "https://github.com/trygveaa/python-tunigo";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/twine/default.nix b/pkgs/development/python-modules/twine/default.nix
index 2002f84439d4..237be5415956 100644
--- a/pkgs/development/python-modules/twine/default.nix
+++ b/pkgs/development/python-modules/twine/default.nix
@@ -50,5 +50,6 @@ buildPythonPackage rec {
     mainProgram = "twine";
     homepage = "https://github.com/pypa/twine";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/u-msgpack-python/default.nix b/pkgs/development/python-modules/u-msgpack-python/default.nix
index 3e1935cfd1dd..98d8097380ae 100644
--- a/pkgs/development/python-modules/u-msgpack-python/default.nix
+++ b/pkgs/development/python-modules/u-msgpack-python/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/vsergeev/u-msgpack-python";
     changelog = "https://github.com/vsergeev/u-msgpack-python/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/umalqurra/default.nix b/pkgs/development/python-modules/umalqurra/default.nix
index 407edb28ff88..e65ebf56a04f 100644
--- a/pkgs/development/python-modules/umalqurra/default.nix
+++ b/pkgs/development/python-modules/umalqurra/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Date Api that support Hijri Umalqurra calendar";
     homepage = "https://github.com/tytkal/python-hijiri-ummalqura";
     license = with licenses; [ publicDomain ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/unpaddedbase64/default.nix b/pkgs/development/python-modules/unpaddedbase64/default.nix
index f21eff8ec6f9..ca6dd1f49207 100644
--- a/pkgs/development/python-modules/unpaddedbase64/default.nix
+++ b/pkgs/development/python-modules/unpaddedbase64/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/matrix-org/python-unpaddedbase64";
     description = "Unpadded Base64";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/update-checker/default.nix b/pkgs/development/python-modules/update-checker/default.nix
index 848028378a45..f89bce320778 100644
--- a/pkgs/development/python-modules/update-checker/default.nix
+++ b/pkgs/development/python-modules/update-checker/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Python module that will check for package updates";
     homepage = "https://github.com/bboe/update_checker";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
index 1ad99b7ff4bd..873779f484d2 100644
--- a/pkgs/development/python-modules/update-copyright/default.nix
+++ b/pkgs/development/python-modules/update-copyright/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     mainProgram = "update-copyright.py";
     homepage = "http://blog.tremily.us/posts/update-copyright";
     license = licenses.gpl3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/vcversioner/default.nix b/pkgs/development/python-modules/vcversioner/default.nix
index 25d569b23cf5..3552e83f961c 100644
--- a/pkgs/development/python-modules/vcversioner/default.nix
+++ b/pkgs/development/python-modules/vcversioner/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "take version numbers from version control";
     homepage = "https://github.com/habnabit/vcversioner";
     license = licenses.isc;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/vega-datasets/default.nix b/pkgs/development/python-modules/vega-datasets/default.nix
index b7de5f6c1b65..0326ce4559cd 100644
--- a/pkgs/development/python-modules/vega-datasets/default.nix
+++ b/pkgs/development/python-modules/vega-datasets/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage rec {
       homepage = "https://github.com/altair-viz/vega_datasets";
       changelog = "https://github.com/altair-viz/vega_datasets/blob/${tag}/CHANGES.md";
       license = lib.licenses.mit;
+      maintainers = [ ];
     };
 }
diff --git a/pkgs/development/python-modules/versiontools/default.nix b/pkgs/development/python-modules/versiontools/default.nix
index d2e3d84727f1..8a9655583a55 100644
--- a/pkgs/development/python-modules/versiontools/default.nix
+++ b/pkgs/development/python-modules/versiontools/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     homepage = "https://launchpad.net/versiontools";
     description = "Smart replacement for plain tuple used in __version__";
     license = licenses.lgpl2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/veryprettytable/default.nix b/pkgs/development/python-modules/veryprettytable/default.nix
index 01ee6b6930cc..fc5a271f987a 100644
--- a/pkgs/development/python-modules/veryprettytable/default.nix
+++ b/pkgs/development/python-modules/veryprettytable/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Simple Python library for easily displaying tabular data in a visually appealing ASCII table format";
     homepage = "https://github.com/smeggingsmegger/VeryPrettyTable";
     license = licenses.free;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/virtualenvwrapper/default.nix b/pkgs/development/python-modules/virtualenvwrapper/default.nix
index 37662921905a..2a132d2f4f5d 100644
--- a/pkgs/development/python-modules/virtualenvwrapper/default.nix
+++ b/pkgs/development/python-modules/virtualenvwrapper/default.nix
@@ -80,5 +80,6 @@ buildPythonPackage rec {
     description = "Enhancements to virtualenv";
     homepage = "https://pypi.python.org/pypi/virtualenvwrapper";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/vmprof/default.nix b/pkgs/development/python-modules/vmprof/default.nix
index e8b28062a829..bf28ed1b069f 100644
--- a/pkgs/development/python-modules/vmprof/default.nix
+++ b/pkgs/development/python-modules/vmprof/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage rec {
     description = "Vmprof client";
     mainProgram = "vmprofshow";
     license = licenses.mit;
+    maintainers = [ ];
     homepage = "https://vmprof.readthedocs.org/";
   };
 }
diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 2652a524678c..1d4fb3f6ca8e 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -97,5 +97,6 @@ buildPythonPackage rec {
     mainProgram = "weasyprint";
     homepage = "https://weasyprint.org/";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/webencodings/default.nix b/pkgs/development/python-modules/webencodings/default.nix
index 334ba54b0ba5..aa6c0ad27eb8 100644
--- a/pkgs/development/python-modules/webencodings/default.nix
+++ b/pkgs/development/python-modules/webencodings/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Character encoding aliases for legacy web content";
     homepage = "https://github.com/SimonSapin/python-webencodings";
     license = lib.licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/whichcraft/default.nix b/pkgs/development/python-modules/whichcraft/default.nix
index e2156831dbb2..ef5965083acb 100644
--- a/pkgs/development/python-modules/whichcraft/default.nix
+++ b/pkgs/development/python-modules/whichcraft/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pydanny/whichcraft";
     description = "Cross-platform cross-python shutil.which functionality";
     license = licenses.bsd3;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/widgetsnbextension/default.nix b/pkgs/development/python-modules/widgetsnbextension/default.nix
index e717e925cf16..adb6425e92d2 100644
--- a/pkgs/development/python-modules/widgetsnbextension/default.nix
+++ b/pkgs/development/python-modules/widgetsnbextension/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     description = "IPython HTML widgets for Jupyter";
     homepage = "https://github.com/jupyter-widgets/ipywidgets/tree/master/python/widgetsnbextension";
     license = ipywidgets.meta.license; # Build from same repo
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/wordfreq/default.nix b/pkgs/development/python-modules/wordfreq/default.nix
index 75c00bfea5fa..5745f86753a3 100644
--- a/pkgs/development/python-modules/wordfreq/default.nix
+++ b/pkgs/development/python-modules/wordfreq/default.nix
@@ -50,5 +50,6 @@ buildPythonPackage rec {
     description = "Library for looking up the frequencies of words in many languages, based on many sources of data";
     homepage = "https://github.com/rspeer/wordfreq/";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
index 8cd817ea1c90..b86a13b00b9d 100644
--- a/pkgs/development/python-modules/xdot/default.nix
+++ b/pkgs/development/python-modules/xdot/default.nix
@@ -67,5 +67,6 @@ buildPythonPackage rec {
     mainProgram = "xdot";
     homepage = "https://github.com/jrfonseca/xdot.py";
     license = licenses.lgpl3Plus;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/xlrd/default.nix b/pkgs/development/python-modules/xlrd/default.nix
index d5a98d170ab5..9997b4feec76 100644
--- a/pkgs/development/python-modules/xlrd/default.nix
+++ b/pkgs/development/python-modules/xlrd/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Library for developers to extract data from Microsoft Excel (tm) spreadsheet files";
     mainProgram = "runxlrd.py";
     license = licenses.bsd0;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/yapsy/default.nix b/pkgs/development/python-modules/yapsy/default.nix
index 256d421f918f..80c7375735e9 100644
--- a/pkgs/development/python-modules/yapsy/default.nix
+++ b/pkgs/development/python-modules/yapsy/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "https://yapsy.sourceforge.net/";
     description = "Yet another plugin system";
     license = licenses.bsd2;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/z3c-checkversions/default.nix b/pkgs/development/python-modules/z3c-checkversions/default.nix
index 400d22584451..40b9700b1353 100644
--- a/pkgs/development/python-modules/z3c-checkversions/default.nix
+++ b/pkgs/development/python-modules/z3c-checkversions/default.nix
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     description = "Find newer package versions on PyPI";
     mainProgram = "checkversions";
     license = licenses.zpl21;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
index 67bee46658f6..ecab917a0297 100644
--- a/pkgs/development/python-modules/zeep/default.nix
+++ b/pkgs/development/python-modules/zeep/default.nix
@@ -88,5 +88,6 @@ buildPythonPackage rec {
     description = "Python SOAP client";
     homepage = "http://docs.python-zeep.org";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/zetup/default.nix b/pkgs/development/python-modules/zetup/default.nix
index 5f46e398bbcb..d43b3a704848 100644
--- a/pkgs/development/python-modules/zetup/default.nix
+++ b/pkgs/development/python-modules/zetup/default.nix
@@ -46,6 +46,7 @@ buildPythonPackage rec {
     description = "Zimmermann's Extensible Tools for Unified Project setups";
     homepage = "https://github.com/zimmermanncode/zetup";
     license = licenses.gpl3Plus;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/zope-deferredimport/default.nix b/pkgs/development/python-modules/zope-deferredimport/default.nix
index 7cc6f18d5e3d..7db62cbe0631 100644
--- a/pkgs/development/python-modules/zope-deferredimport/default.nix
+++ b/pkgs/development/python-modules/zope-deferredimport/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     description = "Allows you to perform imports names that will only be resolved when used in the code";
     homepage = "https://github.com/zopefoundation/zope.deferredimport";
     license = licenses.zpl21;
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/zope-hookable/default.nix b/pkgs/development/python-modules/zope-hookable/default.nix
index 8af1d3d0b752..40f46992ee9b 100644
--- a/pkgs/development/python-modules/zope-hookable/default.nix
+++ b/pkgs/development/python-modules/zope-hookable/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "Supports the efficient creation of “hookable” objects";
     homepage = "https://github.com/zopefoundation/zope.hookable";
     license = licenses.zpl21;
+    maintainers = [ ];
   };
 }
