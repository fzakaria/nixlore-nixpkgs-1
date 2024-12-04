From: "h0m1" <h0m1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ytdl-sub
Date: Wed, 04 Dec 2024 08:10:34 +0000
Message-ID: <361692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361692
X-GitHub-Login: h0m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix build nixpkgs#ytdl-sub on stable or unstable

## Build log

Build Log
```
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
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zwqsna21x02d2ng7p816g0hrjr462z7z-ytdl_sub-2024.11.6.tar.gz
source root is ytdl_sub-2024.11.6
setting SOURCE_DATE_EPOCH to timestamp 1730912542 of file ytdl_sub-2024.11.6/setup.cfg
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
running egg_info
writing src/ytdl_sub.egg-info/PKG-INFO
writing dependency_links to src/ytdl_sub.egg-info/dependency_links.txt
writing entry points to src/ytdl_sub.egg-info/entry_points.txt
writing requirements to src/ytdl_sub.egg-info/requires.txt
writing top-level names to src/ytdl_sub.egg-info/top_level.txt
reading manifest file 'src/ytdl_sub.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'src/ytdl_sub.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
running bdist_wheel
running build
running build_py
creating build/lib/ytdl_sub
copying src/ytdl_sub/__init__.py -> build/lib/ytdl_sub
copying src/ytdl_sub/main.py -> build/lib/ytdl_sub
creating build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/__init__.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/source_variable_validator.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/string_formatter_validators.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/regex_validator.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/file_path_validators.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/nfo_validators.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/audo_codec_validator.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/string_datetime.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/validators.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/string_select_validator.py -> build/lib/ytdl_sub/validators
copying src/ytdl_sub/validators/strict_dict_validator.py -> build/lib/ytdl_sub/validators
creating build/lib/ytdl_sub/cli
copying src/ytdl_sub/cli/__init__.py -> build/lib/ytdl_sub/cli
copying src/ytdl_sub/cli/entrypoint.py -> build/lib/ytdl_sub/cli
copying src/ytdl_sub/cli/output_transaction_log.py -> build/lib/ytdl_sub/cli
copying src/ytdl_sub/cli/output_summary.py -> build/lib/ytdl_sub/cli
creating build/lib/ytdl_sub/thread
copying src/ytdl_sub/thread/__init__.py -> build/lib/ytdl_sub/thread
copying src/ytdl_sub/thread/log_entries_downloaded_listener.py -> build/lib/ytdl_sub/thread
creating build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/audio_extract.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/throttle_protection.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/match_filters.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/subtitles.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/__init__.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/music_tags.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/nfo_tags.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/embed_thumbnail.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/filter_exclude.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/video_tags.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/split_by_chapters.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/chapters.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/format.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/filter_include.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/file_convert.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/output_directory_nfo_tags.py -> build/lib/ytdl_sub/plugins
copying src/ytdl_sub/plugins/date_range.py -> build/lib/ytdl_sub/plugins
creating build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/logger.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/subtitles.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/__init__.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/retry.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/xml.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/file_lock.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/file_path.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/thumbnail.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/system.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/script.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/file_handler.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/chapters.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/exceptions.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/ffmpeg.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/yaml.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/scriptable.py -> build/lib/ytdl_sub/utils
copying src/ytdl_sub/utils/datetime.py -> build/lib/ytdl_sub/utils
creating build/lib/ytdl_sub/subscriptions
copying src/ytdl_sub/subscriptions/subscription_validators.py -> build/lib/ytdl_sub/subscriptions
copying src/ytdl_sub/subscriptions/subscription_ytdl_options.py -> build/lib/ytdl_sub/subscriptions
copying src/ytdl_sub/subscriptions/__init__.py -> build/lib/ytdl_sub/subscriptions
copying src/ytdl_sub/subscriptions/subscription.py -> build/lib/ytdl_sub/subscriptions
copying src/ytdl_sub/subscriptions/base_subscription.py -> build/lib/ytdl_sub/subscriptions
copying src/ytdl_sub/subscriptions/subscription_download.py -> build/lib/ytdl_sub/subscriptions
creating build/lib/ytdl_sub/script
copying src/ytdl_sub/script/__init__.py -> build/lib/ytdl_sub/script
copying src/ytdl_sub/script/script.py -> build/lib/ytdl_sub/script
copying src/ytdl_sub/script/script_output.py -> build/lib/ytdl_sub/script
copying src/ytdl_sub/script/parser.py -> build/lib/ytdl_sub/script
creating build/lib/ytdl_sub/entries
copying src/ytdl_sub/entries/entry_parent.py -> build/lib/ytdl_sub/entries
copying src/ytdl_sub/entries/entry.py -> build/lib/ytdl_sub/entries
copying src/ytdl_sub/entries/__init__.py -> build/lib/ytdl_sub/entries
copying src/ytdl_sub/entries/base_entry.py -> build/lib/ytdl_sub/entries
creating build/lib/ytdl_sub/prebuilt_presets
copying src/ytdl_sub/prebuilt_presets/__init__.py -> build/lib/ytdl_sub/prebuilt_presets
creating build/lib/ytdl_sub/ytdl_additions
copying src/ytdl_sub/ytdl_additions/__init__.py -> build/lib/ytdl_sub/ytdl_additions
copying src/ytdl_sub/ytdl_additions/enhanced_download_archive.py -> build/lib/ytdl_sub/ytdl_additions
creating build/lib/ytdl_sub/config
copying src/ytdl_sub/config/__init__.py -> build/lib/ytdl_sub/config
copying src/ytdl_sub/config/defaults.py -> build/lib/ytdl_sub/config
copying src/ytdl_sub/config/preset.py -> build/lib/ytdl_sub/config
copying src/ytdl_sub/config/config_validator.py -> build/lib/ytdl_sub/config
copying src/ytdl_sub/config/preset_options.py -> build/lib/ytdl_sub/config
copying src/ytdl_sub/config/overrides.py -> build/lib/ytdl_sub/config
copying src/ytdl_sub/config/config_file.py -> build/lib/ytdl_sub/config
creating build/lib/ytdl_sub/downloaders
copying src/ytdl_sub/downloaders/source_plugin.py -> build/lib/ytdl_sub/downloaders
copying src/ytdl_sub/downloaders/__init__.py -> build/lib/ytdl_sub/downloaders
copying src/ytdl_sub/downloaders/ytdlp.py -> build/lib/ytdl_sub/downloaders
copying src/ytdl_sub/downloaders/ytdl_options_builder.py -> build/lib/ytdl_sub/downloaders
creating build/lib/ytdl_sub/cli/parsers
copying src/ytdl_sub/cli/parsers/__init__.py -> build/lib/ytdl_sub/cli/parsers
copying src/ytdl_sub/cli/parsers/main.py -> build/lib/ytdl_sub/cli/parsers
copying src/ytdl_sub/cli/parsers/dl.py -> build/lib/ytdl_sub/cli/parsers
creating build/lib/ytdl_sub/plugins/internal
copying src/ytdl_sub/plugins/internal/__init__.py -> build/lib/ytdl_sub/plugins/internal
copying src/ytdl_sub/plugins/internal/view.py -> build/lib/ytdl_sub/plugins/internal
creating build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/array_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/__init__.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/boolean_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/date_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/error_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/map_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/regex_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/string_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/numeric_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/json_functions.py -> build/lib/ytdl_sub/script/functions
copying src/ytdl_sub/script/functions/conditional_functions.py -> build/lib/ytdl_sub/script/functions
creating build/lib/ytdl_sub/script/utils
copying src/ytdl_sub/script/utils/__init__.py -> build/lib/ytdl_sub/script/utils
copying src/ytdl_sub/script/utils/exception_formatters.py -> build/lib/ytdl_sub/script/utils
copying src/ytdl_sub/script/utils/type_checking.py -> build/lib/ytdl_sub/script/utils
copying src/ytdl_sub/script/utils/exceptions.py -> build/lib/ytdl_sub/script/utils
copying src/ytdl_sub/script/utils/name_validation.py -> build/lib/ytdl_sub/script/utils
creating build/lib/ytdl_sub/script/types
copying src/ytdl_sub/script/types/syntax_tree.py -> build/lib/ytdl_sub/script/types
copying src/ytdl_sub/script/types/__init__.py -> build/lib/ytdl_sub/script/types
copying src/ytdl_sub/script/types/resolvable.py -> build/lib/ytdl_sub/script/types
copying src/ytdl_sub/script/types/variable_dependency.py -> build/lib/ytdl_sub/script/types
copying src/ytdl_sub/script/types/array.py -> build/lib/ytdl_sub/script/types
copying src/ytdl_sub/script/types/function.py -> build/lib/ytdl_sub/script/types
copying src/ytdl_sub/script/types/variable.py -> build/lib/ytdl_sub/script/types
copying src/ytdl_sub/script/types/map.py -> build/lib/ytdl_sub/script/types
creating build/lib/ytdl_sub/entries/script
copying src/ytdl_sub/entries/script/custom_functions.py -> build/lib/ytdl_sub/entries/script
copying src/ytdl_sub/entries/script/__init__.py -> build/lib/ytdl_sub/entries/script
copying src/ytdl_sub/entries/script/variable_types.py -> build/lib/ytdl_sub/entries/script
copying src/ytdl_sub/entries/script/variable_definitions.py -> build/lib/ytdl_sub/entries/script
copying src/ytdl_sub/entries/script/function_scripts.py -> build/lib/ytdl_sub/entries/script
creating build/lib/ytdl_sub/entries/variables
copying src/ytdl_sub/entries/variables/__init__.py -> build/lib/ytdl_sub/entries/variables
copying src/ytdl_sub/entries/variables/override_variables.py -> build/lib/ytdl_sub/entries/variables
creating build/lib/ytdl_sub/prebuilt_presets/helpers
copying src/ytdl_sub/prebuilt_presets/helpers/__init__.py -> build/lib/ytdl_sub/prebuilt_presets/helpers
creating build/lib/ytdl_sub/prebuilt_presets/music
copying src/ytdl_sub/prebuilt_presets/music/__init__.py -> build/lib/ytdl_sub/prebuilt_presets/music
creating build/lib/ytdl_sub/prebuilt_presets/internal
copying src/ytdl_sub/prebuilt_presets/internal/__init__.py -> build/lib/ytdl_sub/prebuilt_presets/internal
creating build/lib/ytdl_sub/prebuilt_presets/tv_show
copying src/ytdl_sub/prebuilt_presets/tv_show/__init__.py -> build/lib/ytdl_sub/prebuilt_presets/tv_show
creating build/lib/ytdl_sub/prebuilt_presets/music_videos
copying src/ytdl_sub/prebuilt_presets/music_videos/__init__.py -> build/lib/ytdl_sub/prebuilt_presets/music_videos
creating build/lib/ytdl_sub/config/validators
copying src/ytdl_sub/config/validators/variable_validation.py -> build/lib/ytdl_sub/config/validators
copying src/ytdl_sub/config/validators/__init__.py -> build/lib/ytdl_sub/config/validators
copying src/ytdl_sub/config/validators/options.py -> build/lib/ytdl_sub/config/validators
creating build/lib/ytdl_sub/config/plugin
copying src/ytdl_sub/config/plugin/__init__.py -> build/lib/ytdl_sub/config/plugin
copying src/ytdl_sub/config/plugin/preset_plugins.py -> build/lib/ytdl_sub/config/plugin
copying src/ytdl_sub/config/plugin/plugin_mapping.py -> build/lib/ytdl_sub/config/plugin
copying src/ytdl_sub/config/plugin/plugin.py -> build/lib/ytdl_sub/config/plugin
copying src/ytdl_sub/config/plugin/plugin_operation.py -> build/lib/ytdl_sub/config/plugin
creating build/lib/ytdl_sub/downloaders/url
copying src/ytdl_sub/downloaders/url/__init__.py -> build/lib/ytdl_sub/downloaders/url
copying src/ytdl_sub/downloaders/url/downloader.py -> build/lib/ytdl_sub/downloaders/url
copying src/ytdl_sub/downloaders/url/validators.py -> build/lib/ytdl_sub/downloaders/url
creating build/lib/ytdl_sub/downloaders/info_json
copying src/ytdl_sub/downloaders/info_json/__init__.py -> build/lib/ytdl_sub/downloaders/info_json
copying src/ytdl_sub/downloaders/info_json/info_json_downloader.py -> build/lib/ytdl_sub/downloaders/info_json
running egg_info
writing src/ytdl_sub.egg-info/PKG-INFO
writing dependency_links to src/ytdl_sub.egg-info/dependency_links.txt
writing entry points to src/ytdl_sub.egg-info/entry_points.txt
writing requirements to src/ytdl_sub.egg-info/requires.txt
writing top-level names to src/ytdl_sub.egg-info/top_level.txt
reading manifest file 'src/ytdl_sub.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'src/ytdl_sub.egg-info/SOURCES.txt'
copying src/ytdl_sub/prebuilt_presets/helpers/download_deletion_options.yaml -> build/lib/ytdl_sub/prebuilt_presets/helpers
copying src/ytdl_sub/prebuilt_presets/helpers/filtering.yaml -> build/lib/ytdl_sub/prebuilt_presets/helpers
copying src/ytdl_sub/prebuilt_presets/helpers/media_quality.yaml -> build/lib/ytdl_sub/prebuilt_presets/helpers
copying src/ytdl_sub/prebuilt_presets/helpers/players.yaml -> build/lib/ytdl_sub/prebuilt_presets/helpers
copying src/ytdl_sub/prebuilt_presets/helpers/url.yaml -> build/lib/ytdl_sub/prebuilt_presets/helpers
copying src/ytdl_sub/prebuilt_presets/helpers/url_bilateral.yaml -> build/lib/ytdl_sub/prebuilt_presets/helpers
copying src/ytdl_sub/prebuilt_presets/helpers/url_categorized.yaml -> build/lib/ytdl_sub/prebuilt_presets/helpers
copying src/ytdl_sub/prebuilt_presets/music/albums_from_chapters.yaml -> build/lib/ytdl_sub/prebuilt_presets/music
copying src/ytdl_sub/prebuilt_presets/music/albums_from_playlists.yaml -> build/lib/ytdl_sub/prebuilt_presets/music
copying src/ytdl_sub/prebuilt_presets/music/other_websites.yaml -> build/lib/ytdl_sub/prebuilt_presets/music
copying src/ytdl_sub/prebuilt_presets/music/singles.yaml -> build/lib/ytdl_sub/prebuilt_presets/music
copying src/ytdl_sub/prebuilt_presets/internal/view.yaml -> build/lib/ytdl_sub/prebuilt_presets/internal
copying src/ytdl_sub/prebuilt_presets/tv_show/episode.yaml -> build/lib/ytdl_sub/prebuilt_presets/tv_show
copying src/ytdl_sub/prebuilt_presets/tv_show/tv_show.yaml -> build/lib/ytdl_sub/prebuilt_presets/tv_show
copying src/ytdl_sub/prebuilt_presets/tv_show/tv_show_by_date.yaml -> build/lib/ytdl_sub/prebuilt_presets/tv_show
copying src/ytdl_sub/prebuilt_presets/tv_show/tv_show_collection.yaml -> build/lib/ytdl_sub/prebuilt_presets/tv_show
copying src/ytdl_sub/prebuilt_presets/music_videos/music_video_base.yaml -> build/lib/ytdl_sub/prebuilt_presets/music_videos
copying src/ytdl_sub/prebuilt_presets/music_videos/music_video_extras.yaml -> build/lib/ytdl_sub/prebuilt_presets/music_videos
copying src/ytdl_sub/prebuilt_presets/music_videos/music_videos.yaml -> build/lib/ytdl_sub/prebuilt_presets/music_videos
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/ytdl_sub
creating build/bdist.linux-x86_64/wheel/ytdl_sub/validators
copying build/lib/ytdl_sub/validators/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/source_variable_validator.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/string_formatter_validators.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/regex_validator.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/file_path_validators.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/nfo_validators.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/audo_codec_validator.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/string_datetime.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/validators.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/string_select_validator.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
copying build/lib/ytdl_sub/validators/strict_dict_validator.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/validators
creating build/bdist.linux-x86_64/wheel/ytdl_sub/cli
copying build/lib/ytdl_sub/cli/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/cli
copying build/lib/ytdl_sub/cli/entrypoint.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/cli
copying build/lib/ytdl_sub/cli/output_transaction_log.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/cli
creating build/bdist.linux-x86_64/wheel/ytdl_sub/cli/parsers
copying build/lib/ytdl_sub/cli/parsers/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/cli/parsers
copying build/lib/ytdl_sub/cli/parsers/main.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/cli/parsers
copying build/lib/ytdl_sub/cli/parsers/dl.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/cli/parsers
copying build/lib/ytdl_sub/cli/output_summary.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/cli
copying build/lib/ytdl_sub/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub
creating build/bdist.linux-x86_64/wheel/ytdl_sub/thread
copying build/lib/ytdl_sub/thread/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/thread
copying build/lib/ytdl_sub/thread/log_entries_downloaded_listener.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/thread
creating build/bdist.linux-x86_64/wheel/ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/audio_extract.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/throttle_protection.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/match_filters.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/subtitles.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/music_tags.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/nfo_tags.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/embed_thumbnail.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/filter_exclude.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
creating build/bdist.linux-x86_64/wheel/ytdl_sub/plugins/internal
copying build/lib/ytdl_sub/plugins/internal/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins/internal
copying build/lib/ytdl_sub/plugins/internal/view.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins/internal
copying build/lib/ytdl_sub/plugins/video_tags.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/split_by_chapters.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/chapters.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/format.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/filter_include.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/file_convert.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/output_directory_nfo_tags.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
copying build/lib/ytdl_sub/plugins/date_range.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/plugins
creating build/bdist.linux-x86_64/wheel/ytdl_sub/utils
copying build/lib/ytdl_sub/utils/logger.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/subtitles.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/retry.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/xml.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/file_lock.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/file_path.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/thumbnail.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/system.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/script.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/file_handler.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/chapters.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/exceptions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/ffmpeg.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/yaml.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/scriptable.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
copying build/lib/ytdl_sub/utils/datetime.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/utils
creating build/bdist.linux-x86_64/wheel/ytdl_sub/subscriptions
copying build/lib/ytdl_sub/subscriptions/subscription_validators.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/subscriptions
copying build/lib/ytdl_sub/subscriptions/subscription_ytdl_options.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/subscriptions
copying build/lib/ytdl_sub/subscriptions/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/subscriptions
copying build/lib/ytdl_sub/subscriptions/subscription.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/subscriptions
copying build/lib/ytdl_sub/subscriptions/base_subscription.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/subscriptions
copying build/lib/ytdl_sub/subscriptions/subscription_download.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/subscriptions
creating build/bdist.linux-x86_64/wheel/ytdl_sub/script
creating build/bdist.linux-x86_64/wheel/ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/array_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/boolean_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/date_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/error_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/map_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/regex_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/string_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/numeric_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/json_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/functions/conditional_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/functions
copying build/lib/ytdl_sub/script/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script
creating build/bdist.linux-x86_64/wheel/ytdl_sub/script/utils
copying build/lib/ytdl_sub/script/utils/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/utils
copying build/lib/ytdl_sub/script/utils/exception_formatters.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/utils
copying build/lib/ytdl_sub/script/utils/type_checking.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/utils
copying build/lib/ytdl_sub/script/utils/exceptions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/utils
copying build/lib/ytdl_sub/script/utils/name_validation.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/utils
copying build/lib/ytdl_sub/script/script.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script
copying build/lib/ytdl_sub/script/script_output.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script
copying build/lib/ytdl_sub/script/parser.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script
creating build/bdist.linux-x86_64/wheel/ytdl_sub/script/types
copying build/lib/ytdl_sub/script/types/syntax_tree.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/types
copying build/lib/ytdl_sub/script/types/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/types
copying build/lib/ytdl_sub/script/types/resolvable.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/types
copying build/lib/ytdl_sub/script/types/variable_dependency.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/types
copying build/lib/ytdl_sub/script/types/array.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/types
copying build/lib/ytdl_sub/script/types/function.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/types
copying build/lib/ytdl_sub/script/types/variable.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/types
copying build/lib/ytdl_sub/script/types/map.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/script/types
copying build/lib/ytdl_sub/main.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub
creating build/bdist.linux-x86_64/wheel/ytdl_sub/entries
copying build/lib/ytdl_sub/entries/entry_parent.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries
copying build/lib/ytdl_sub/entries/entry.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries
copying build/lib/ytdl_sub/entries/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries
creating build/bdist.linux-x86_64/wheel/ytdl_sub/entries/script
copying build/lib/ytdl_sub/entries/script/custom_functions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries/script
copying build/lib/ytdl_sub/entries/script/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries/script
copying build/lib/ytdl_sub/entries/script/variable_types.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries/script
copying build/lib/ytdl_sub/entries/script/variable_definitions.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries/script
copying build/lib/ytdl_sub/entries/script/function_scripts.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries/script
creating build/bdist.linux-x86_64/wheel/ytdl_sub/entries/variables
copying build/lib/ytdl_sub/entries/variables/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries/variables
copying build/lib/ytdl_sub/entries/variables/override_variables.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries/variables
copying build/lib/ytdl_sub/entries/base_entry.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/entries
creating build/bdist.linux-x86_64/wheel/ytdl_sub/prebuilt_presets
creating build/bdist.linux-x86_64/wheel/ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/helpers/url_categorized.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/helpers/filtering.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/helpers/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/helpers/players.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/helpers/download_deletion_options.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/helpers/url_bilateral.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/helpers/media_quality.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/helpers/url.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/helpers
copying build/lib/ytdl_sub/prebuilt_presets/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets
creating build/bdist.linux-x86_64/wheel/ytdl_sub/prebuilt_presets/music
copying build/lib/ytdl_sub/prebuilt_presets/music/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music
copying build/lib/ytdl_sub/prebuilt_presets/music/other_websites.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music
copying build/lib/ytdl_sub/prebuilt_presets/music/singles.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music
copying build/lib/ytdl_sub/prebuilt_presets/music/albums_from_playlists.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music
copying build/lib/ytdl_sub/prebuilt_presets/music/albums_from_chapters.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music
creating build/bdist.linux-x86_64/wheel/ytdl_sub/prebuilt_presets/internal
copying build/lib/ytdl_sub/prebuilt_presets/internal/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/internal
copying build/lib/ytdl_sub/prebuilt_presets/internal/view.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/internal
creating build/bdist.linux-x86_64/wheel/ytdl_sub/prebuilt_presets/tv_show
copying build/lib/ytdl_sub/prebuilt_presets/tv_show/episode.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/tv_show
copying build/lib/ytdl_sub/prebuilt_presets/tv_show/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/tv_show
copying build/lib/ytdl_sub/prebuilt_presets/tv_show/tv_show_collection.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/tv_show
copying build/lib/ytdl_sub/prebuilt_presets/tv_show/tv_show_by_date.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/tv_show
copying build/lib/ytdl_sub/prebuilt_presets/tv_show/tv_show.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/tv_show
creating build/bdist.linux-x86_64/wheel/ytdl_sub/prebuilt_presets/music_videos
copying build/lib/ytdl_sub/prebuilt_presets/music_videos/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music_videos
copying build/lib/ytdl_sub/prebuilt_presets/music_videos/music_videos.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music_videos
copying build/lib/ytdl_sub/prebuilt_presets/music_videos/music_video_extras.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music_videos
copying build/lib/ytdl_sub/prebuilt_presets/music_videos/music_video_base.yaml -> build/bdist.linux-x86_64/wheel/./ytdl_sub/prebuilt_presets/music_videos
creating build/bdist.linux-x86_64/wheel/ytdl_sub/ytdl_additions
copying build/lib/ytdl_sub/ytdl_additions/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/ytdl_additions
copying build/lib/ytdl_sub/ytdl_additions/enhanced_download_archive.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/ytdl_additions
creating build/bdist.linux-x86_64/wheel/ytdl_sub/config
creating build/bdist.linux-x86_64/wheel/ytdl_sub/config/validators
copying build/lib/ytdl_sub/config/validators/variable_validation.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config/validators
copying build/lib/ytdl_sub/config/validators/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config/validators
copying build/lib/ytdl_sub/config/validators/options.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config/validators
copying build/lib/ytdl_sub/config/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config
copying build/lib/ytdl_sub/config/defaults.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config
copying build/lib/ytdl_sub/config/preset.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config
copying build/lib/ytdl_sub/config/config_validator.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config
copying build/lib/ytdl_sub/config/preset_options.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config
copying build/lib/ytdl_sub/config/overrides.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config
copying build/lib/ytdl_sub/config/config_file.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config
creating build/bdist.linux-x86_64/wheel/ytdl_sub/config/plugin
copying build/lib/ytdl_sub/config/plugin/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config/plugin
copying build/lib/ytdl_sub/config/plugin/preset_plugins.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config/plugin
copying build/lib/ytdl_sub/config/plugin/plugin_mapping.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config/plugin
copying build/lib/ytdl_sub/config/plugin/plugin.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config/plugin
copying build/lib/ytdl_sub/config/plugin/plugin_operation.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/config/plugin
creating build/bdist.linux-x86_64/wheel/ytdl_sub/downloaders
copying build/lib/ytdl_sub/downloaders/source_plugin.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders
copying build/lib/ytdl_sub/downloaders/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders
creating build/bdist.linux-x86_64/wheel/ytdl_sub/downloaders/url
copying build/lib/ytdl_sub/downloaders/url/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders/url
copying build/lib/ytdl_sub/downloaders/url/downloader.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders/url
copying build/lib/ytdl_sub/downloaders/url/validators.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders/url
creating build/bdist.linux-x86_64/wheel/ytdl_sub/downloaders/info_json
copying build/lib/ytdl_sub/downloaders/info_json/__init__.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders/info_json
copying build/lib/ytdl_sub/downloaders/info_json/info_json_downloader.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders/info_json
copying build/lib/ytdl_sub/downloaders/ytdlp.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders
copying build/lib/ytdl_sub/downloaders/ytdl_options_builder.py -> build/bdist.linux-x86_64/wheel/./ytdl_sub/downloaders
running install_egg_info
Copying src/ytdl_sub.egg-info to build/bdist.linux-x86_64/wheel/./ytdl_sub-2024.11.6-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/ytdl_sub-2024.11.6.dist-info/WHEEL
creating '/build/ytdl_sub-2024.11.6/dist/.tmp-7vim2dua/ytdl_sub-2024.11.6-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'ytdl_sub/__init__.py'
adding 'ytdl_sub/main.py'
adding 'ytdl_sub/cli/__init__.py'
adding 'ytdl_sub/cli/entrypoint.py'
adding 'ytdl_sub/cli/output_summary.py'
adding 'ytdl_sub/cli/output_transaction_log.py'
adding 'ytdl_sub/cli/parsers/__init__.py'
adding 'ytdl_sub/cli/parsers/dl.py'
adding 'ytdl_sub/cli/parsers/main.py'
adding 'ytdl_sub/config/__init__.py'
adding 'ytdl_sub/config/config_file.py'
adding 'ytdl_sub/config/config_validator.py'
adding 'ytdl_sub/config/defaults.py'
adding 'ytdl_sub/config/overrides.py'
adding 'ytdl_sub/config/preset.py'
adding 'ytdl_sub/config/preset_options.py'
adding 'ytdl_sub/config/plugin/__init__.py'
adding 'ytdl_sub/config/plugin/plugin.py'
adding 'ytdl_sub/config/plugin/plugin_mapping.py'
adding 'ytdl_sub/config/plugin/plugin_operation.py'
adding 'ytdl_sub/config/plugin/preset_plugins.py'
adding 'ytdl_sub/config/validators/__init__.py'
adding 'ytdl_sub/config/validators/options.py'
adding 'ytdl_sub/config/validators/variable_validation.py'
adding 'ytdl_sub/downloaders/__init__.py'
adding 'ytdl_sub/downloaders/source_plugin.py'
adding 'ytdl_sub/downloaders/ytdl_options_builder.py'
adding 'ytdl_sub/downloaders/ytdlp.py'
adding 'ytdl_sub/downloaders/info_json/__init__.py'
adding 'ytdl_sub/downloaders/info_json/info_json_downloader.py'
adding 'ytdl_sub/downloaders/url/__init__.py'
adding 'ytdl_sub/downloaders/url/downloader.py'
adding 'ytdl_sub/downloaders/url/validators.py'
adding 'ytdl_sub/entries/__init__.py'
adding 'ytdl_sub/entries/base_entry.py'
adding 'ytdl_sub/entries/entry.py'
adding 'ytdl_sub/entries/entry_parent.py'
adding 'ytdl_sub/entries/script/__init__.py'
adding 'ytdl_sub/entries/script/custom_functions.py'
adding 'ytdl_sub/entries/script/function_scripts.py'
adding 'ytdl_sub/entries/script/variable_definitions.py'
adding 'ytdl_sub/entries/script/variable_types.py'
adding 'ytdl_sub/entries/variables/__init__.py'
adding 'ytdl_sub/entries/variables/override_variables.py'
adding 'ytdl_sub/plugins/__init__.py'
adding 'ytdl_sub/plugins/audio_extract.py'
adding 'ytdl_sub/plugins/chapters.py'
adding 'ytdl_sub/plugins/date_range.py'
adding 'ytdl_sub/plugins/embed_thumbnail.py'
adding 'ytdl_sub/plugins/file_convert.py'
adding 'ytdl_sub/plugins/filter_exclude.py'
adding 'ytdl_sub/plugins/filter_include.py'
adding 'ytdl_sub/plugins/format.py'
adding 'ytdl_sub/plugins/match_filters.py'
adding 'ytdl_sub/plugins/music_tags.py'
adding 'ytdl_sub/plugins/nfo_tags.py'
adding 'ytdl_sub/plugins/output_directory_nfo_tags.py'
adding 'ytdl_sub/plugins/split_by_chapters.py'
adding 'ytdl_sub/plugins/subtitles.py'
adding 'ytdl_sub/plugins/throttle_protection.py'
adding 'ytdl_sub/plugins/video_tags.py'
adding 'ytdl_sub/plugins/internal/__init__.py'
adding 'ytdl_sub/plugins/internal/view.py'
adding 'ytdl_sub/prebuilt_presets/__init__.py'
adding 'ytdl_sub/prebuilt_presets/helpers/__init__.py'
adding 'ytdl_sub/prebuilt_presets/helpers/download_deletion_options.yaml'
adding 'ytdl_sub/prebuilt_presets/helpers/filtering.yaml'
adding 'ytdl_sub/prebuilt_presets/helpers/media_quality.yaml'
adding 'ytdl_sub/prebuilt_presets/helpers/players.yaml'
adding 'ytdl_sub/prebuilt_presets/helpers/url.yaml'
adding 'ytdl_sub/prebuilt_presets/helpers/url_bilateral.yaml'
adding 'ytdl_sub/prebuilt_presets/helpers/url_categorized.yaml'
adding 'ytdl_sub/prebuilt_presets/internal/__init__.py'
adding 'ytdl_sub/prebuilt_presets/internal/view.yaml'
adding 'ytdl_sub/prebuilt_presets/music/__init__.py'
adding 'ytdl_sub/prebuilt_presets/music/albums_from_chapters.yaml'
adding 'ytdl_sub/prebuilt_presets/music/albums_from_playlists.yaml'
adding 'ytdl_sub/prebuilt_presets/music/other_websites.yaml'
adding 'ytdl_sub/prebuilt_presets/music/singles.yaml'
adding 'ytdl_sub/prebuilt_presets/music_videos/__init__.py'
adding 'ytdl_sub/prebuilt_presets/music_videos/music_video_base.yaml'
adding 'ytdl_sub/prebuilt_presets/music_videos/music_video_extras.yaml'
adding 'ytdl_sub/prebuilt_presets/music_videos/music_videos.yaml'
adding 'ytdl_sub/prebuilt_presets/tv_show/__init__.py'
adding 'ytdl_sub/prebuilt_presets/tv_show/episode.yaml'
adding 'ytdl_sub/prebuilt_presets/tv_show/tv_show.yaml'
adding 'ytdl_sub/prebuilt_presets/tv_show/tv_show_by_date.yaml'
adding 'ytdl_sub/prebuilt_presets/tv_show/tv_show_collection.yaml'
adding 'ytdl_sub/script/__init__.py'
adding 'ytdl_sub/script/parser.py'
adding 'ytdl_sub/script/script.py'
adding 'ytdl_sub/script/script_output.py'
adding 'ytdl_sub/script/functions/__init__.py'
adding 'ytdl_sub/script/functions/array_functions.py'
adding 'ytdl_sub/script/functions/boolean_functions.py'
adding 'ytdl_sub/script/functions/conditional_functions.py'
adding 'ytdl_sub/script/functions/date_functions.py'
adding 'ytdl_sub/script/functions/error_functions.py'
adding 'ytdl_sub/script/functions/json_functions.py'
adding 'ytdl_sub/script/functions/map_functions.py'
adding 'ytdl_sub/script/functions/numeric_functions.py'
adding 'ytdl_sub/script/functions/regex_functions.py'
adding 'ytdl_sub/script/functions/string_functions.py'
adding 'ytdl_sub/script/types/__init__.py'
adding 'ytdl_sub/script/types/array.py'
adding 'ytdl_sub/script/types/function.py'
adding 'ytdl_sub/script/types/map.py'
adding 'ytdl_sub/script/types/resolvable.py'
adding 'ytdl_sub/script/types/syntax_tree.py'
adding 'ytdl_sub/script/types/variable.py'
adding 'ytdl_sub/script/types/variable_dependency.py'
adding 'ytdl_sub/script/utils/__init__.py'
adding 'ytdl_sub/script/utils/exception_formatters.py'
adding 'ytdl_sub/script/utils/exceptions.py'
adding 'ytdl_sub/script/utils/name_validation.py'
adding 'ytdl_sub/script/utils/type_checking.py'
adding 'ytdl_sub/subscriptions/__init__.py'
adding 'ytdl_sub/subscriptions/base_subscription.py'
adding 'ytdl_sub/subscriptions/subscription.py'
adding 'ytdl_sub/subscriptions/subscription_download.py'
adding 'ytdl_sub/subscriptions/subscription_validators.py'
adding 'ytdl_sub/subscriptions/subscription_ytdl_options.py'
adding 'ytdl_sub/thread/__init__.py'
adding 'ytdl_sub/thread/log_entries_downloaded_listener.py'
adding 'ytdl_sub/utils/__init__.py'
adding 'ytdl_sub/utils/chapters.py'
adding 'ytdl_sub/utils/datetime.py'
adding 'ytdl_sub/utils/exceptions.py'
adding 'ytdl_sub/utils/ffmpeg.py'
adding 'ytdl_sub/utils/file_handler.py'
adding 'ytdl_sub/utils/file_lock.py'
adding 'ytdl_sub/utils/file_path.py'
adding 'ytdl_sub/utils/logger.py'
adding 'ytdl_sub/utils/retry.py'
adding 'ytdl_sub/utils/script.py'
adding 'ytdl_sub/utils/scriptable.py'
adding 'ytdl_sub/utils/subtitles.py'
adding 'ytdl_sub/utils/system.py'
adding 'ytdl_sub/utils/thumbnail.py'
adding 'ytdl_sub/utils/xml.py'
adding 'ytdl_sub/utils/yaml.py'
adding 'ytdl_sub/validators/__init__.py'
adding 'ytdl_sub/validators/audo_codec_validator.py'
adding 'ytdl_sub/validators/file_path_validators.py'
adding 'ytdl_sub/validators/nfo_validators.py'
adding 'ytdl_sub/validators/regex_validator.py'
adding 'ytdl_sub/validators/source_variable_validator.py'
adding 'ytdl_sub/validators/strict_dict_validator.py'
adding 'ytdl_sub/validators/string_datetime.py'
adding 'ytdl_sub/validators/string_formatter_validators.py'
adding 'ytdl_sub/validators/string_select_validator.py'
adding 'ytdl_sub/validators/validators.py'
adding 'ytdl_sub/ytdl_additions/__init__.py'
adding 'ytdl_sub/ytdl_additions/enhanced_download_archive.py'
adding 'ytdl_sub-2024.11.6.dist-info/LICENSE'
adding 'ytdl_sub-2024.11.6.dist-info/METADATA'
adding 'ytdl_sub-2024.11.6.dist-info/WHEEL'
adding 'ytdl_sub-2024.11.6.dist-info/entry_points.txt'
adding 'ytdl_sub-2024.11.6.dist-info/top_level.txt'
adding 'ytdl_sub-2024.11.6.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mytdl_sub-2024.11.6-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ytdl_sub-2024.11.6-py3-none-any.whl
  - yt-dlp==2024.11.4 not satisfied by version 2024.11.18
```
## Additional context

There is an error `yt-dlp==2024.11.4 not satisfied by version 2024.11.18`.  In nix we have currently yt-dlp  2024.11.18 but the dependency in ytdl-sub is 2024.11.4

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241202.f9f0d5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(test): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/45bzbkwnyb6nikgc7jkrn7vjibhy4xhk-source`

## Notify maintainers

@LoCrealloc  @mweinelt @ryantm

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361692
